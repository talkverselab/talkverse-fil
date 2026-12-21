// 토크버스 필수 회화 확인(12-14): 회화 첫 화면 맨 위 줄에 필수 5편·「★ 필수」, 그리고 series 를 뺀 원고면 주제 줄로 내려가는지. 'SHOT:' 줄마다 호스트가 캡처한다.
// 실행: python3 tools/pane_shots.py <아이폰 UDID> <출력폴더> integration_test/review_shots_test.dart
// 필리핀어앱에서 열려 있는 메뉴만(fil_ready.dart): 발음 · 회화 · 커리큘럼 · 절벽 단어 · L0 · 문법 · 언어감각.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:filipino_universe/core/l10n.dart';
import 'package:filipino_universe/services/dialogue_service.dart';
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

  testWidgets('tv essentials 12-14', timeout: const Timeout(Duration(minutes: 6)), (t) async {
    await embedInit(standalone: true);
    await UiLang.init();
    await UiLang.set('ko');
    await t.pumpWidget(embedApp());
    await wait(t, 3000);
    await DialogueService.instance.ensureLoaded();
    // ignore: avoid_print
    print('ESSENTIALS:${DialogueService.instance.essentials.map((d) => d.id).join(',')}');
    await push(t, const DialogueHomeScreen(), 'tv_top');
    await back(t);
    await UiLang.set('en');
    await wait(t, 6000);
    await push(t, const DialogueHomeScreen(), 'tv_top');
    await back(t);
    await UiLang.set('ko');
    await wait(t, 3000);
    // 서버 원고에서 series 를 뺀 것과 같은 편으로 바꿔 넣는다(같은 fromJson 길)
    for (final p in ['life/tv_01', 'friends/tv_02', 'friends/tv_03', 'life/tv_04', 'life/tv_05']) {
      final j = json.decode(await rootBundle.loadString('assets/data/dialogues/R1/$p.json')) as Map<String, dynamic>..remove('series');
      DialogueService.instance.debugPut(Dialogue.fromJson(j));
    }
    // ignore: avoid_print
    print('ESSENTIALS_AFTER:${DialogueService.instance.essentials.length} LIFE_HAS_TV01:${DialogueService.instance.list(region: 'R1', island: 'life').any((d) => d.id == 'tv_01')}');
    await push(t, const DialogueHomeScreen(), 'no_series_top');
    await push(t, const DialogueListScreen(region: 'R1', island: 'life'), 'no_series_life');
  });
}
