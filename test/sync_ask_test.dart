import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:filipino_universe/core/ui_lang.dart';
import 'package:filipino_universe/screens/profile_screen.dart';
import 'package:filipino_universe/screens/sync_screen.dart';
import 'package:filipino_universe/services/content_sync.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 모든 주소를 이 기기의 가짜 서버로 돌린다.
class _ToLocal extends HttpOverrides {
  _ToLocal(this.port);
  final int port;
  @override
  HttpClient createHttpClient(SecurityContext? context) => _Client(super.createHttpClient(context), port);
}

class _Client implements HttpClient {
  _Client(this._c, this.port);
  final HttpClient _c;
  final int port;
  @override
  set connectionTimeout(Duration? d) => _c.connectionTimeout = d;
  @override
  Future<HttpClientRequest> getUrl(Uri u) => _c.getUrl(Uri.parse('http://127.0.0.1:$port${u.path}'));
  @override
  void close({bool force = false}) => _c.close(force: force);
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

/// 묻기 전에는 받지 않고, 「나중에」는 멈추고 다시 묻지 않으며, 설정에서 이어 받고 멈춘다(uk 공지 12-25 23:00).
void main() {
  testWidgets('묻기 → 멈춤 → 다시 안 물음 → 설정에서 받기·멈추기·바로 다시 받기', (t) async {
    final dir = Directory.systemTemp.createTempSync('fil_sync_ask');
    addTearDown(() => dir.deleteSync(recursive: true));
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (_) async => dir.path);
    SharedPreferences.setMockInitialValues({});
    UiLang.debugSet('ko', const {});
    PackageInfo.setMockInitialValues(appName: 'a', packageName: 'p', version: '0', buildNumber: '0', buildSignature: '');
    const total = 60;
    final served = <String, int>{};
    var files = 0;
    final old = HttpOverrides.current;
    late HttpServer server;
    await t.runAsync(() async {
      HttpOverrides.global = null;
      server = await HttpServer.bind('127.0.0.1', 0);
      server.listen((r) async {
        final path = r.uri.path;
        try {
          if (path.endsWith('manifest')) {
            r.response.write(json.encode({
              'items': [
                if (path.endsWith('audio/manifest'))
                  for (var i = 0; i < total; i++) {'episode': 'e', 'turn': i, 'voice': 'm', 'key': 'audio/fil/e/${i}_m.mp4?v=1'}
              ]
            }));
          } else {
            files++;
            await Future<void>.delayed(const Duration(milliseconds: 40));
            served[path] = (served[path] ?? 0) + 1;
            r.response.add([1, 2, 3]);
          }
          await r.response.close();
        } catch (_) {} // 앱이 끊은 연결
      });
    });
    HttpOverrides.global = _ToLocal(server.port);
    addTearDown(() => HttpOverrides.global = old);
    final sync = ContentSync.instance;
    Future<void> settle(bool Function() done, String what) async {
      for (var i = 0; i < 200 && !done(); i++) {
        await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 15)));
        await t.pump(const Duration(milliseconds: 100));
      }
      expect(done(), isTrue, reason: what);
    }

    Future<void> idle(int ms) => t.runAsync(() => Future<void>.delayed(Duration(milliseconds: ms)));

    expect(await t.runAsync(sync.init), isTrue, reason: '처음에는 묻는다');
    t.view.physicalSize = const Size(320, 568); // 작은 화면에서도 넘치지 않는다
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(const MaterialApp(home: SyncScreen(next: Text('HOME'))));
    await idle(200);
    await t.pump();
    expect(find.text('회화 음성 60개 · 약 3MB'), findsOneWidget); // 그림이 없으면 그림이라고 하지 않는다
    expect(files, 0, reason: '누르기 전에는 받지 않는다');

    await t.ensureVisible(find.text('지금 받기'));
    await t.tap(find.text('지금 받기'));
    await t.pump();
    await settle(() => sync.remaining.audio < total - 6, '받기 시작');
    await t.ensureVisible(find.text('멈추고 앱 먼저 열기'));
    await t.tap(find.text('멈추고 앱 먼저 열기'));
    await settle(() => !sync.progress.value.running && find.text('HOME').evaluate().isNotEmpty, '멈추고 앱이 열림');
    await idle(100);
    final stopped = files;
    await idle(300);
    expect(files, stopped, reason: '정말 멈춘다');
    expect(sync.remaining.audio, greaterThan(0));

    expect(await t.runAsync(sync.init), isFalse, reason: '다음에 켤 때 다시 묻지 않는다');

    // 프로필 · 설정에서 이어 받기
    t.view.physicalSize = const Size(400, 3000);
    await t.pumpWidget(const MaterialApp(key: ValueKey('p'), home: ProfileScreen()));
    await t.pump();
    expect(find.textContaining('회화 음성 ${sync.remaining.audio}개'), findsOneWidget);
    await t.tap(find.text('학습 자료 내려받기'));
    await t.pumpAndSettle();
    expect(files, stopped);
    await t.tap(find.text('지금 받기'));
    await t.pump();
    final before = sync.remaining.audio;
    await settle(() => sync.remaining.audio < before, '이어 받기');
    // 멈추고 바로 다시 — 멈추는 중인 옛 받기에 붙지 않고 끝까지 받는다
    await t.tap(find.text('멈추기'));
    await t.pump();
    await t.tap(find.text('지금 받기'));
    await t.pump();
    await settle(() => sync.remaining.audio == 0 && find.text('모두 받았어요.').evaluate().isNotEmpty, '끝까지 받음');
    expect(served.length, total);
    await t.tap(find.byType(BackButton));
    await t.pumpAndSettle();
    expect(find.text('학습 자료 내려받기'), findsNothing, reason: '다 받으면 설정 줄이 없어진다');
    expect(await t.runAsync(sync.init), isFalse);
    await t.pumpWidget(const SizedBox());
    await t.runAsync(() => server.close(force: true));
  });

  testWidgets('받지 못한 것이 있으면 알리고 다시 받기를 보인다', (t) async {
    final old = HttpOverrides.current;
    late HttpServer server;
    final dir = Directory.systemTemp.createTempSync('fil_sync_fail');
    addTearDown(() => dir.deleteSync(recursive: true));
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (_) async => dir.path);
    await t.runAsync(() async {
      HttpOverrides.global = null;
      server = await HttpServer.bind('127.0.0.1', 0);
      server.listen((r) async {
        if (r.uri.path.endsWith('manifest')) {
          r.response.write(json.encode({
            'items': [if (r.uri.path.endsWith('audio/manifest')) for (var i = 0; i < 3; i++) {'episode': 'x', 'turn': i, 'voice': 'm', 'key': 'audio/fil/x/${i}_m.mp4?v=1'}]
          }));
        } else {
          r.response.statusCode = 404;
        }
        await r.response.close();
      });
    });
    HttpOverrides.global = _ToLocal(server.port);
    addTearDown(() => HttpOverrides.global = old);
    expect(await t.runAsync(ContentSync.instance.init), isTrue);
    await t.pumpWidget(const MaterialApp(home: SyncScreen(next: Text('HOME'))));
    await t.tap(find.text('지금 받기'));
    for (var i = 0; i < 100 && find.text('3개를 받지 못했어요.').evaluate().isEmpty; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 15)));
      await t.pump(const Duration(milliseconds: 100));
    }
    expect(find.text('3개를 받지 못했어요.'), findsOneWidget);
    expect(find.text('다시 받기'), findsOneWidget);
    expect(find.text('HOME'), findsNothing);
    await t.pumpWidget(const SizedBox());
    await t.runAsync(() => server.close(force: true));
  });
}
