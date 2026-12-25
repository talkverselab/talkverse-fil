import 'package:flutter/material.dart' hide Text;
import '../core/tr_text.dart';

import '../core/l10n.dart';
import '../core/theme.dart';
import '../services/content_sync.dart';

/// 학습 자료(회화 음성·그림) 내려받기 화면 — 개수·크기를 먼저 보이고 「지금 받기 / 나중에」를 묻는다. 누르기 전에는 받지 않는다.
/// 「나중에」·「멈추고 앱 먼저 열기」는 정말 멈추고, 다음에 켤 때 다시 묻지 않는다 — 남은 것은 프로필 · 설정에서 이어 받는다(uk 공지 12-25 23:00).
/// 받지 않은 동안 음성은 네트워크로 재생하고, 그림 자리는 이모지로 그린다.
/// [next] 가 있으면 시작 화면(끝나면 그리로 넘어감), 없으면 설정에서 연 화면.
class SyncScreen extends StatefulWidget {
  final Widget? next;
  const SyncScreen({super.key, this.next});

  /// 이번 실행에서 이미 지나갔는지 — 화면 언어를 바꾸면 MaterialApp 을 새로 그리는데 그때 내려받기 화면이 또 나오지 않게(th·km 과 같게).
  static bool passed = false;

  /// 「회화 음성 1800개 · 약 64MB」 — 서버에 있는 것만 적는다. 남은 것이 없으면 null.
  static String? sizeText() {
    final r = ContentSync.instance.remaining;
    if (r.pics + r.audio == 0) return null;
    return [
      if (r.audio > 0) trf('회화 음성 {0}개', [r.audio]),
      if (r.pics > 0) trf('그림 {0}장', [r.pics]),
      trf('약 {0}MB', [r.mb]),
    ].join(' · ');
  }

  @override
  State<SyncScreen> createState() => _SyncScreenState();
}

class _SyncScreenState extends State<SyncScreen> {
  String? _size = SyncScreen.sizeText(); // 받는 동안 줄어들지 않게 시작할 때 값을 쓴다
  bool _left = false;
  bool _started = false;
  int _run = 0; // 멈춘 받기가 뒤늦게 끝나 새 받기의 화면을 바꾸지 않게
  int _failed = 0;

  bool get _atStart => widget.next != null;

  void _start() {
    final run = ++_run;
    setState(() {
      _size = SyncScreen.sizeText();
      _started = true;
      _failed = 0;
    });
    ContentSync.instance.download().then((_) {
      if (!mounted || _left || run != _run) return;
      final r = ContentSync.instance.remaining;
      if (r.pics + r.audio > 0) {
        setState(() => _failed = r.pics + r.audio);
      } else if (_atStart) {
        _go();
      } else {
        setState(() => _size = null);
      }
    });
  }

  /// 시작 화면: 멈추고 앱을 연다.
  void _later() {
    ContentSync.instance.later().ignore();
    _go();
  }

  /// 설정에서 연 화면: 멈추고 「이어 받기」로 돌아간다.
  void _stop() {
    ContentSync.instance.later().ignore();
    setState(() {
      _run++;
      _size = SyncScreen.sizeText();
      _started = false;
      _failed = 0;
    });
  }

  void _go() {
    if (_left) return;
    _left = true;
    SyncScreen.passed = true;
    Navigator.of(context).pushReplacement(PageRouteBuilder(
      pageBuilder: (_, _, _) => widget.next!,
      transitionsBuilder: (_, a, _, child) => FadeTransition(opacity: a, child: child),
      transitionDuration: const Duration(milliseconds: 350),
    ));
  }

  @override
  void dispose() {
    if (_started && !_left) ContentSync.instance.cancel(); // 뒤로 가기로 나가도 멈춘다
    super.dispose();
  }

  Widget _primary(String label) => FilledButton(
        onPressed: _start,
        style: FilledButton.styleFrom(backgroundColor: AppColors.kluayMai, foregroundColor: Colors.white, minimumSize: const Size.fromHeight(50), shape: const StadiumBorder()),
        child: Text(label, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w800)),
      );

  Widget _secondary(String label, VoidCallback onPressed) => OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(foregroundColor: AppColors.khram, side: const BorderSide(color: AppColors.thong), minimumSize: const Size.fromHeight(46), shape: const StadiumBorder()),
        child: Text(label, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w700)),
      );

  @override
  Widget build(BuildContext context) {
    const small = TextStyle(fontSize: 12.5, color: AppColors.khramLight, height: 1.5);
    final size = _size;
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: _atStart ? null : AppBar(title: Text(tr('학습 자료 내려받기'))),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                if (_atStart) ...[
                  Text(tr('필리핀어유니버스'), textAlign: TextAlign.center, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.kluayMaiDeep)),
                  const SizedBox(height: 28),
                ],
                if (size == null && !_atStart) // 시작 화면에는 언제나 나갈 단추가 있어야 한다
                  Text(tr('모두 받았어요.'), textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.khram))
                else ...[
                  Text(_started ? tr('학습 자료를 내려받는 중') : tr('학습 자료 내려받기'), textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.khram)),
                  const SizedBox(height: 8),
                  if (size != null) Text(size, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.khram)),
                  const SizedBox(height: 14),
                  if (!_started) ...[
                    if (_atStart) ...[
                      Text(tr('「나중에」를 고르면 받지 않고 앱을 엽니다. 「프로필 · 설정」에서 언제든 받을 수 있어요.'), textAlign: TextAlign.center, style: small),
                      const SizedBox(height: 6),
                    ],
                    Text(tr('모바일 데이터를 쓰고 있다면 와이파이에서 받는 것이 좋아요.'), textAlign: TextAlign.center, style: small),
                    const SizedBox(height: 20),
                    _primary(tr('지금 받기')),
                    if (_atStart) ...[
                      const SizedBox(height: 10),
                      _secondary(tr('나중에'), _later),
                    ],
                  ] else ...[
                    ValueListenableBuilder<SyncProgress>(
                      valueListenable: ContentSync.instance.progress,
                      builder: (context, p, _) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(value: p.total == 0 ? null : p.ratio, minHeight: 10, backgroundColor: AppColors.creamDeep, color: AppColors.kluayMai),
                        ),
                        const SizedBox(height: 10),
                        Text('${p.done} / ${p.total}', textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, color: AppColors.thongDeep)),
                      ]),
                    ),
                    const SizedBox(height: 24),
                    if (_failed > 0) ...[
                      Text(trf('{0}개를 받지 못했어요.', [_failed]), textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.khram)),
                      const SizedBox(height: 10),
                      _primary(tr('다시 받기')),
                      if (_atStart) const SizedBox(height: 10),
                    ],
                    if (_atStart)
                      _secondary(tr(_failed > 0 ? '나중에' : '멈추고 앱 먼저 열기'), _later)
                    else if (_failed == 0)
                      _secondary(tr('멈추기'), _stop),
                  ],
                ],
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
