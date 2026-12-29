import 'screens/ui_lang_select_screen.dart';
import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';

import 'core/display_feature_inset.dart';
import 'core/embed_env.dart';
import 'core/l10n.dart';
import 'core/theme.dart';
import 'data/entitlement.dart';
import 'data/purchase.dart';
import 'screens/main_screen.dart';
import 'screens/sync_screen.dart';
import 'services/auth_service.dart';
import 'services/cliff_service.dart';
import 'services/content_sync.dart';
import 'services/script_sync.dart';
import 'services/dev_notes.dart';
import 'services/ko_reading.dart';
import 'services/learner_prefs.dart';
import 'services/update_service.dart';
import 'widgets/dev_note_overlay.dart';
import 'services/usage.dart';
import 'services/dialogue_audio.dart';
import 'services/tts_service.dart';

export 'core/embed_env.dart' show embedded;

/// 통합 앱(Talkverse) 연결점 — 2026-11-09 ~/talkverse/talkverse-app/EMBED_GUIDE.md.
/// 단독 앱 `main()` 도 이 두 함수를 쓴다: `await embedInit(standalone: true)` → `runApp(embedApp())`.
/// 통합 앱: `await embedInit()` → 이 언어 화면을 열 때 `embedApp(onSwitchLanguage: …)`.

bool _inited = false;

/// 켤 때 하는 일(서버 원고·그림 목록)의 결과 — null 이면 하는 중(시작 화면), 끝나면 내려받기 화면을 띄울지.
/// embedInit 이 도중에 실패해도 시작 화면에 갇히지 않게 처음 값은 false.
final ValueNotifier<bool?> _startup = ValueNotifier(false);

/// 「다른 언어 배우기」 — 통합 앱이 넘긴 콜백(없으면 메뉴를 안 보인다).
VoidCallback? switchLanguage;

/// 초기화(runApp 제외). 여러 번 불러도 한 번만 한다. 기기에 있는 것만 읽고 돌아온다 —
/// 서버를 기다리는 일은 [_startupWork] 가 시작 화면을 띄운 채 이어서 한다(uk 공지 12-25 20:45, 통합 앱도 같음).
Future<void> embedInit({bool standalone = false}) async {
  if (_inited) return;
  _inited = true;
  embedded = !standalone;
  WidgetsFlutterBinding.ensureInitialized();
  // 하나가 실패해도 나머지와 앱은 이어진다(my·km 에서 옮김 12-29).
  await _safe('독음 설정', KoReadingPrefs.load);
  await _safe('화면 언어', AppLangPrefs.load);
  await _safe('학습자', LearnerPrefs.load);
  CliffService.instance.ensureLoaded(); // 절벽구간 배지 — 기다리지 않음
  await _safe('메모', DevNotes.instance.load);
  await _safe('로그인', AuthService.instance.init); // 오프라인이어도 앱은 뜬다
  await _safe('서비스', () async {
    Usage.init(); // 화면 열람 기록(기다리지 않음)
    WidgetsBinding.instance.addObserver(_PauseAudio()); // 앱이 뒤로 가면 소리를 멈춘다(외부 리뷰 12-13)
    Purchase.ownStream = standalone; // 통합 앱이면 결제 스트림은 공용 결제가 넘겨준다
    Entitlement.configure(); // 스토어 상품(기다리지 않음) — 가격표 ~/talkverse/PRICING.md
    if (standalone) UpdateService.instance.loadCurrent(); // 앱 버전 표시(단독 앱만)
  });
  _startup.value = null;
  _startupWork().then((v) => _startup.value = v); // 기다리지 않는다 — 화면을 먼저 그린다
}

Future<void> _safe(String what, Future<void> Function() f) async {
  try {
    await f();
  } catch (e) {
    debugPrint('embedInit: $what 실패 $e');
  }
}

/// 서버를 기다리는 시작 일 — 원고와 그림 목록을 함께 확인한다. 하나가 실패해도 앱은 열린다(예외를 내지 않는다).
Future<bool> _startupWork() async {
  final (_, sync) = await (_script(), _art()).wait;
  DevNotes.instance.flushQueue();
  return sync;
}

Future<void> _script() async {
  // 회화 원고는 켤 때마다 무조건 서버 판을 확인해 받는다 — 그림·음성 내려받기(선택·「나중에」)와 따로(2026-11-18, 일본어앱 114 와 같게).
  // 느린 망에서는 startupWait 까지만 기다리고 앱을 연다(받기는 뒤에서 이어지고, 끝나면 회화 목록을 다시 읽는다).
  try {
    await ScriptSync.instance
        .refresh()
        .then((changed) => changed ? UiLang.reload() : null) // 새 화면 문구도 이번 실행부터(늦게 끝나도)
        .timeout(ScriptSync.startupWait);
  } catch (_) {}
}

Future<bool> _art() async {
  // 그림(장면 컷·단어 그림)·회화 음성 기기 내려받기: 버전이 다르면 로딩 화면에서 받고 시작
  // 그림 목록 확인도 6초까지만 — 넘으면 묻지 않고 앱을 연다(다음 실행에 다시 확인)
  try {
    return await ContentSync.instance
        .init(large: _isTablet(), female: LearnerPrefs.isFemale)
        .timeout(const Duration(seconds: 6));
  } catch (_) {
    return false;
  }
}

/// 짧은 변 600 이상(태블릿·폴드 펼침)이면 큰 장면 컷(1168)을 받는다.
bool _isTablet() {
  try {
    final v = WidgetsBinding.instance.platformDispatcher.views.first;
    final s = v.physicalSize / v.devicePixelRatio;
    return s.shortestSide >= 600;
  } catch (_) {
    return false;
  }
}

/// runApp 에 넘기는 위젯(통합 앱은 이 언어 화면으로). [onSwitchLanguage] 가 있으면 프로필 설정 맨 위에 「다른 언어 배우기」.
Widget embedApp({VoidCallback? onSwitchLanguage}) {
  switchLanguage = onSwitchLanguage;
  return FilipinoUniverseApp(startup: _startup);
}

class FilipinoUniverseApp extends StatelessWidget {
  final ValueListenable<bool?> startup;
  const FilipinoUniverseApp({super.key, required this.startup});

  @override
  Widget build(BuildContext context) {
    // 표시 언어가 바뀌면 key 가 바뀌어 앱 전체가 새로 그려진다 (홈으로 돌아감).
    return ValueListenableBuilder<String>(
      valueListenable: UiLang.notifier,
      builder: (context, lang, _) => MaterialApp(
          key: ValueKey(lang),
          title: tr('필리핀어유니버스'),
          debugShowCheckedModeBanner: false,
          navigatorKey: DevNotes.instance.navigatorKey,
          navigatorObservers: [DevNotes.instance.observer],
          theme: AppTheme.light(fontFamily: appFontFamily),
          darkTheme: AppTheme.dark(),
          themeMode: ThemeMode.light,
          // 아이폰 Dynamic Type·갤럭시 글자 크기 설정이 커도 타일이 깨지지 않게 1.2배까지만
          builder: (context, child) {
            final mq = MediaQuery.of(context);
            return MediaQuery(
              data: mq.copyWith(textScaler: mq.textScaler.clamp(maxScaleFactor: 1.2)),
              // 두 화면 기기(듀오) 가림·좌우 시스템 여백 — 모든 화면 공통(외부 리뷰 12-13)
              child: DisplayFeatureInset(child: DevNoteOverlay(child: child ?? const SizedBox.shrink())),
            );
          },
          home: ValueListenableBuilder<bool?>(
            valueListenable: startup,
            builder: (_, sync, _) => sync == null ? const BootScreen() : firstRunHome(syncFirst: sync, home: const MainScreen()),
          ),
      ),
    );
  }
}

/// 켤 때 준비하는 동안 바로 보이는 시작 화면. 화면 언어를 아직 모를 수 있어 글자는 언어 이름(필리핀어)만.
class BootScreen extends StatelessWidget {
  const BootScreen({super.key});
  @override
  Widget build(BuildContext context) => const Directionality(
        textDirection: TextDirection.ltr,
        child: ColoredBox(
          color: AppColors.cream,
          child: Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text('Filipino',
                  textScaler: TextScaler.noScaling,
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.w800, color: AppColors.khram, decoration: TextDecoration.none)),
              SizedBox(height: 24),
              SizedBox(width: 28, height: 28, child: CircularProgressIndicator(strokeWidth: 3, color: AppColors.kluayMai)),
            ]),
          ),
        ),
      );
}

/// 첫 실행 순서 = 내려받기 → 화면 언어 고르기 → 홈(사용자 확정 12-08). 두 번째부터는 받을 것이 있을 때만 내려받기, 아니면 바로 홈.
Widget firstRunHome({required bool syncFirst, required Widget home}) {
  final next = _FirstLang(child: home);
  return syncFirst && !SyncScreen.passed ? SyncScreen(next: next) : next;
}

/// 처음 켰을 때 화면 언어를 한 번 묻는다(사용자 지시 2026-12-03). 고른 뒤에는 그대로 [child].
class _FirstLang extends StatefulWidget {
  final Widget child;
  const _FirstLang({required this.child});

  @override
  State<_FirstLang> createState() => _FirstLangState();
}

class _FirstLangState extends State<_FirstLang> {
  @override
  Widget build(BuildContext context) =>
      UiLang.chosen ? widget.child : UiLangSelectScreen(onDone: () => setState(() {}));
}

/// 앱이 뒤로 가면(홈 단추·전화·화면 끔) 재생 중인 회화 음성·기기 음성을 멈춘다.
class _PauseAudio with WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.paused && state != AppLifecycleState.hidden) return;
    try {
      TtsService.instance.stopSequence();
      TtsService.instance.stop();
      DialogueAudio.instance.stop();
    } catch (_) {}
  }
}
