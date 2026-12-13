// 심사 준비 화면 찍기(uk 12-10 — kk 본보기). 한국어 화면 → 영어 화면 차례로, 'SHOT:<번호>_<이름>_<언어>' 줄마다 호스트가 캡처한다.
// 실행: python3 tools/pane_shots.py <아이폰 UDID> <출력폴더> integration_test/review_shots_test.dart
// 필리핀어앱에서 열려 있는 메뉴만(fil_ready.dart): 발음 · 회화 · 커리큘럼 · 절벽 단어 · L0 · 문법 · 언어감각.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:filipino_universe/core/l10n.dart';
import 'package:filipino_universe/embed.dart';
import 'package:filipino_universe/screens/curriculum_screen.dart';
import 'package:filipino_universe/screens/dialogue_screen.dart';
import 'package:filipino_universe/screens/fil_sound_screen.dart';
import 'package:filipino_universe/screens/grammar_hub_screen.dart';
import 'package:filipino_universe/screens/login_screen.dart';
import 'package:filipino_universe/screens/paywall_screen.dart';
import 'package:filipino_universe/screens/quick_phrases_screen.dart';
import 'package:filipino_universe/screens/sense_course_screen.dart';
import 'package:filipino_universe/screens/ui_lang_select_screen.dart';
import 'package:filipino_universe/screens/word_freq_screen.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  Future<void> wait(WidgetTester t, int ms) async {
    final end = DateTime.now().add(Duration(milliseconds: ms));
    while (DateTime.now().isBefore(end)) {
      await t.pump(const Duration(milliseconds: 100));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
  }

  var n = 0;
  Future<void> shot(WidgetTester t, String name) async {
    await wait(t, 2000);
    n++;
    // ignore: avoid_print
    print('SHOT:${n.toString().padLeft(2, '0')}_${name}_${UiLang.code}');
    await wait(t, 2500);
  }

  NavigatorState nav(WidgetTester t) => t.state<NavigatorState>(find.byType(Navigator).first);

  Future<void> push(WidgetTester t, Widget w, String name) async {
    nav(t).push(MaterialPageRoute(builder: (_) => w));
    await wait(t, 2500);
    await shot(t, name);
  }

  Future<void> back(WidgetTester t) async {
    nav(t).popUntil((r) => r.isFirst);
    await wait(t, 1000);
  }

  Future<void> tab(WidgetTester t, String label) async {
    final f = find.descendant(of: find.byType(NavigationBar), matching: find.text(tr(label)));
    if (f.evaluate().isEmpty) return;
    await t.tap(f.first);
    await wait(t, 1500);
  }

  /// 화면을 한 쪽 아래로 밀어 한 장 더 찍는다(긴 화면의 아랫부분).
  Future<void> scrolled(WidgetTester t, String name) async {
    final s = find.byType(Scrollable);
    if (s.evaluate().isEmpty) return;
    await t.drag(s.first, const Offset(0, -600));
    await wait(t, 1200);
    await shot(t, name);
  }

  Future<void> dialogues(WidgetTester t) async {
    await push(t, const DialogueHomeScreen(), 'dialogue_list');
    await push(t, const DialogueListScreen(region: 'R1', island: 'life'), 'dialogue_island');
    final tiles = find.byType(ListTile);
    if (tiles.evaluate().isNotEmpty) {
      await t.tap(tiles.first);
      await wait(t, 3000);
      await shot(t, 'dialogue_episode');
    }
    await back(t);
  }

  Future<void> locked(WidgetTester t) async {
    PaywallScreen.show(nav(t).context);
    await wait(t, 12000); // 스토어 확인 10초 제한이 끝난 상태(돌림표 없이)
    await shot(t, 'paywall');
    nav(t).pop();
    await wait(t, 800);
    await push(t, const DialogueListScreen(region: 'R2', island: 'life'), 'locked_list');
    final tiles = find.byType(ListTile);
    if (tiles.evaluate().isNotEmpty) {
      await t.tap(tiles.last);
      await wait(t, 3000);
      await shot(t, 'locked_tap');
    }
    await back(t);
  }

  Future<void> sense(WidgetTester t) async {
    await push(t, const SenseCourseScreen(), 'sense_course');
    final ses = find.descendant(of: find.byType(SenseCourseScreen), matching: find.byType(InkWell));
    if (ses.evaluate().isNotEmpty) {
      await t.tap(ses.first);
      await wait(t, 3000);
      await shot(t, 'sense_session');
      await scrolled(t, 'sense_session_more');
    }
    await back(t);
  }

  testWidgets('fix shots 12-13', timeout: const Timeout(Duration(minutes: 8)), (t) async {
    await embedInit(standalone: true);
    await UiLang.init();
    await UiLang.set('ko');
    await t.pumpWidget(embedApp());
    await wait(t, 3000);
    await push(t, const QuickPhrasesScreen(), 'l0_map');
    await back(t);
    await UiLang.set('en');
    await wait(t, 9000);
    await push(t, const QuickPhrasesScreen(), 'l0_map');
    await back(t);
    PaywallScreen.show(nav(t).context);
    await wait(t, 3000);
    await shot(t, 'paywall');
  });
}
