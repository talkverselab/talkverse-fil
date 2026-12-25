import 'package:flutter/material.dart' hide Text;
import '../core/tr_text.dart';

import '../core/l10n.dart';
import '../core/prefs.dart';

/// 한글 독음 표시 전역 설정 — 모든 메뉴 공용. 기본은 켬, 고른 대로 기억한다.
enum ReadingStyle { ko, off }

class KoReadingPrefs {
  KoReadingPrefs._();

  static const _key = 'show_ko_reading';

  /// 표시 여부 (off 가 아니면 true).
  static final ValueNotifier<bool> show = ValueNotifier<bool>(false);
  static final ValueNotifier<ReadingStyle> style = ValueNotifier<ReadingStyle>(ReadingStyle.off);

  static Future<void> load() async {
    final p = await Prefs.getInstance();
    // 예전 판은 성조·로마자까지 네 가지를 돌렸다(태국어 바탕) — 켬·끔만 이어받는다
    style.value = (p.getBool(_key) ?? true) ? ReadingStyle.ko : ReadingStyle.off;
    show.value = style.value != ReadingStyle.off;
  }

  static Future<void> set(ReadingStyle s) async {
    style.value = s;
    show.value = s != ReadingStyle.off;
    final p = await Prefs.getInstance();
    await p.setBool(_key, show.value);
  }

  static Future<void> toggle() => set(style.value == ReadingStyle.off ? ReadingStyle.ko : ReadingStyle.off);

  /// 켤 때 격려 안내(사용자 지시 2026-11-07) — 앱바 버튼·회화 칩·프로필이 함께 쓴다.
  static void encourage(BuildContext context) {
    ScaffoldMessenger.maybeOf(context)
      ?..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(tr('힘들어도 독음을 보지 않고 익혀보세요'))));
  }

  /// 켜기·끄기(켜면 한글 독음). 회화 칩·프로필 줄.
  static Future<void> switchShown(BuildContext context) async {
    final on = style.value == ReadingStyle.off;
    if (on) encourage(context);
    await set(on ? ReadingStyle.ko : ReadingStyle.off);
  }
}

/// 앱바용 독음 토글 버튼 — 한 / 숨김.
class KoReadingToggleAction extends StatelessWidget {
  const KoReadingToggleAction({super.key});

  @override
  Widget build(BuildContext context) {
    // 한글 독음은 한국어 화면 전용 — 다른 화면 언어에서는 단추도 숨긴다(uk 리뷰 12-10)
    if (!UiLang.isKo) return const SizedBox.shrink();
    final base = IconTheme.of(context).color ??
        Theme.of(context).colorScheme.onSurface;
    return ValueListenableBuilder<ReadingStyle>(
      valueListenable: KoReadingPrefs.style,
      builder: (context, s, _) {
        final on = s != ReadingStyle.off;
        final color = on ? base : base.withValues(alpha: 0.35);
        return IconButton(
          tooltip: on ? '한글 독음 (탭: 숨기기)' : '독음 숨김 (탭: 한글 독음)',
          onPressed: () {
            if (s == ReadingStyle.off) KoReadingPrefs.encourage(context);
            KoReadingPrefs.toggle();
          },
          icon: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              border: Border.all(color: color, width: 1.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              '한',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: color,
                decoration: on ? null : TextDecoration.lineThrough,
              ),
            ),
          ),
        );
      },
    );
  }
}

/// 독음 텍스트 — 전역 설정이 켜져 있을 때만 한글 독음.
class KoReadingText extends StatelessWidget {
  const KoReadingText(this.reading, {super.key, this.th, this.style, this.textAlign});

  final String reading;
  final String? th;
  final TextStyle? style;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<ReadingStyle>(
        valueListenable: KoReadingPrefs.style,
        builder: (context, s, _) => s == ReadingStyle.off ? const SizedBox.shrink() : Text(reading, textAlign: textAlign, style: style),
      );
}
