import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:filipino_universe/embed.dart';
import 'package:filipino_universe/screens/dialogue_screen.dart';
import 'package:filipino_universe/services/dialogue_service.dart';
import 'package:filipino_universe/screens/ui_lang_select_screen.dart';
import 'package:filipino_universe/services/script_sync.dart';

/// 답이 영영 오지 않는 서버.
class _Hang extends HttpOverrides {
  static int asked = 0;
  @override
  HttpClient createHttpClient(SecurityContext? context) => _HangClient();
}

class _HangClient implements HttpClient {
  @override
  Duration? connectionTimeout;
  @override
  Future<HttpClientRequest> getUrl(Uri url) {
    _Hang.asked++;
    return Completer<HttpClientRequest>().future;
  }

  @override
  void close({bool force = false}) {}
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

/// 켤 때 서버를 기다리지 않고 화면부터 그린다(uk 공지 12-25 20:45). 통합 앱(embedded)의 길로 실제 embedInit 을 돌린다.
void main() {
  test('서버 원고는 3초까지만 기다린다', () => expect(ScriptSync.startupWait, const Duration(seconds: 3)));

  testWidgets('시작 화면은 아무 준비 없이 그려진다', (t) async {
    await t.pumpWidget(const BootScreen());
    expect(find.text('Filipino'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(t.takeException(), isNull);
  });

  testWidgets('통합 앱: 서버가 답하지 않아도 embedInit 은 바로 끝나고, 시작 화면 뒤 6초면 앱이 열린다', (t) async {
    final dir = Directory.systemTemp.createTempSync('fil_startup');
    addTearDown(() => dir.deleteSync(recursive: true));
    SharedPreferences.setMockInitialValues({});
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (_) async => dir.path);
    final old = HttpOverrides.current;
    HttpOverrides.global = _Hang();
    addTearDown(() => HttpOverrides.global = old);

    await t.runAsync(() async {
      final w = Stopwatch()..start();
      await embedInit();
      expect(w.elapsed, lessThan(const Duration(seconds: 2)));
      expect(embedded, isTrue);
    });
    await t.pumpWidget(embedApp());
    expect(find.byType(BootScreen), findsOneWidget);
    expect(find.byType(UiLangSelectScreen), findsNothing);
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 6500)));
    await t.pump();
    expect(_Hang.asked, greaterThan(0)); // 정말 서버에 물었다
    expect(find.byType(BootScreen), findsNothing);
    expect(find.byType(UiLangSelectScreen), findsOneWidget);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('서버 원고가 늦게 와도 열려 있는 목록이 바뀐다', (t) async {
    final j = json.decode(File('assets/data/dialogues/R1/life/tv_01.json').readAsStringSync()) as Map<String, dynamic>
      ..['id'] = 'late_01'
      ..['title'] = '늦게 온 편'
      ..remove('series'); // 필수 회화는 주제 목록에 나오지 않는다
    await t.pumpWidget(const MaterialApp(home: DialogueListScreen(region: 'R1', island: 'life')));
    expect(find.textContaining('늦게 온 편', findRichText: true), findsNothing);
    DialogueService.instance.debugPut(Dialogue.fromJson(j));
    await t.pump();
    expect(find.textContaining('늦게 온 편', findRichText: true), findsWidgets);
  });
}
