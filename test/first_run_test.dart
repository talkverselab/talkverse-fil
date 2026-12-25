import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:filipino_universe/core/prefs.dart';
import 'package:filipino_universe/core/ui_lang.dart';
import 'package:filipino_universe/embed.dart';
import 'package:filipino_universe/screens/sync_screen.dart';
import 'package:filipino_universe/screens/ui_lang_select_screen.dart';

/// 첫 실행 = 내려받기 → 화면 언어 고르기 → 홈(사용자 확정 12-08, uk 공지 12-25).
void main() {
  const home = Scaffold(body: Text('HOME'));

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    SyncScreen.passed = false;
    UiLang.chosen = false;
    UiLang.debugSet('ko', const {});
    UiLang.notifier.value = 'ko';
  });
  tearDown(() {
    SyncScreen.passed = false;
    UiLang.debugSet('ko', const {});
  });

  // 앱과 같게: 화면 언어가 바뀌면 key 가 바뀌어 처음부터 다시 그린다
  Widget app({required bool syncFirst}) => ValueListenableBuilder<String>(
        valueListenable: UiLang.notifier,
        builder: (_, lang, _) => MaterialApp(key: ValueKey(lang), home: firstRunHome(syncFirst: syncFirst, home: home)),
      );

  Future<void> pick(WidgetTester t, String code) async {
    final tile = find.byKey(ValueKey('ui-lang-$code'));
    await t.scrollUntilVisible(tile, 200, scrollable: find.byType(Scrollable).first);
    await t.tap(tile);
    await t.pump();
    await t.runAsync(() async {
      await t.tap(find.byKey(const ValueKey('ui-lang-ok')));
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    await t.pumpAndSettle();
  }

  for (final code in ['ko', 'ja']) {
    testWidgets('내려받기 → 화면 언어 → 홈 (고른 말 $code — 지금과 같은 말이어도 멈추지 않는다)', (t) async {
      await t.pumpWidget(app(syncFirst: true));
      expect(find.byType(SyncScreen), findsOneWidget);
      expect(find.byType(UiLangSelectScreen), findsNothing);
      await t.tap(find.byType(OutlinedButton)); // 나중에
      await t.pumpAndSettle();
      expect(find.byType(UiLangSelectScreen), findsOneWidget);
      expect(find.text('HOME'), findsNothing);
      await pick(t, code);
      expect(find.text('HOME'), findsOneWidget);
      expect(find.byType(SyncScreen), findsNothing); // 언어가 바뀌어 다시 그려도 또 나오지 않는다
      expect(find.byType(UiLangSelectScreen), findsNothing);
    });
  }

  testWidgets('받을 것이 없으면 화면 언어부터, 이미 고른 사람은 바로 홈', (t) async {
    await t.pumpWidget(app(syncFirst: false));
    expect(find.byType(UiLangSelectScreen), findsOneWidget);
    await t.pumpWidget(const SizedBox());
    UiLang.chosen = true;
    await t.pumpWidget(app(syncFirst: false));
    expect(find.text('HOME'), findsOneWidget);
  });

  testWidgets('고르기 전에는 기기 언어로 짐작 — 고르기 화면은 그대로 나온다', (t) async {
    addTearDown(t.platformDispatcher.clearLocaleTestValue);
    for (final (dev, want) in [('es', 'es'), ('zh', 'zh-Hant'), ('ko', 'ko'), ('sv', 'en'), ('fil', 'en'), ('tl', 'en')]) {
      t.platformDispatcher.localeTestValue = Locale(dev);
      await t.runAsync(() async {
        final p = await Prefs.getInstance(); // 앞 시험에서 고른 말이 남아 있다
        await p.remove('ui_lang');
        await UiLang.init();
      });
      expect([UiLang.code, UiLang.chosen, UiLang.has(UiLang.guess())], [want, false, true], reason: dev);
    }
  });

  testWidgets('언어 이름은 번역하지 않고 제 글자로', (t) async {
    UiLang.debugSet('en', const {'한국어': 'Korean', '언어를 골라 주세요': 'Choose'});
    await t.pumpWidget(MaterialApp(home: UiLangSelectScreen(onDone: () {})));
    expect(find.text('한국어'), findsOneWidget);
    expect(find.text('Korean'), findsNothing);
    expect(find.text('언어를 골라 주세요'), findsOneWidget);
  });

  test('내려받기 화면 문구가 20개 언어 묶음에 모두 있다', () {
    final src = File('lib/screens/sync_screen.dart').readAsStringSync();
    final keys = {
      for (final m in RegExp(r"trf?\('([^']+)'").allMatches(src)) m[1]!,
      '나중에',
      '멈추고 앱 먼저 열기',
      // 앞서 나간 빌드(15 까지)가 쓰는 문구 — 서버 묶음에 남겨 둔다
      '그림을 내려받는 중',
      '그림 내려받기',
      '그림 {0}장 · 약 {1}MB',
      '처음 한 번만 그림을 내려받습니다. 다음부터는 바로 열립니다.',
      '나중에 — 그림 없이 먼저 열기',
    }..remove('필리핀어유니버스');
    expect(keys.length, greaterThan(6));
    for (final (code, _, _) in UiLang.langs.skip(1)) {
      final s = (json.decode(File('assets/data/i18n/$code.json').readAsStringSync()) as Map)['s'] as Map;
      expect([for (final k in keys) if (!s.containsKey(k)) k], isEmpty, reason: code);
    }
  });
}
