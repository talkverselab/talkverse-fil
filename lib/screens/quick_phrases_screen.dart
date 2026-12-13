import 'dart:convert';

import 'package:flutter/material.dart' hide Text;
import '../core/tr_text.dart';

import '../core/theme.dart';
import '../services/ko_reading.dart';
import '../services/memorized_store.dart';
import '../services/tts_service.dart';
import '../widgets/thai_decor.dart';
import '../widgets/l0_map.dart';
import '../core/l10n.dart';
import '../core/platform.dart';
import '../core/embed_env.dart';

/// 바로 문장 — 필리핀에서 바로 쓰는 짧은 문장 모음(data/l0/phrases.txt).
/// 카테고리 칩 + 큰 카드 + TTS. 여행·일상에서 바로 꺼내 쓰는 코너.
class QuickPhrasesScreen extends StatefulWidget {
  const QuickPhrasesScreen({super.key});

  @override
  State<QuickPhrasesScreen> createState() => _QuickPhrasesScreenState();
}

class _Category {
  final String id;
  final String name;
  final String emoji;
  final String place; // 동네 지도 장소 id(assets/data/map_places.json)
  final List<_Phrase> phrases;
  _Category(this.id, this.name, this.emoji, this.place, this.phrases);
}

class _Phrase {
  final String th;
  final String roman;
  final String ko;
  _Phrase(this.th, this.roman, this.ko);
}

class _QuickPhrasesScreenState extends State<QuickPhrasesScreen> {
  List<_Category> _categories = [];
  int _catIdx = 0;
  bool _loading = true;
  StudyMode _mode = StudyMode.all;

  List<L0Place> _places = const [];
  bool _showMap = true;

  @override
  void initState() {
    super.initState();
    L0Place.load().then((p) {
      if (mounted) setState(() => _places = p);
    });
    MemorizedStore.load().then((_) {
      if (mounted) setState(() {});
    });
    _load();
  }

  void _cycleMode() {
    setState(() {
      _mode =
          StudyMode.values[(_mode.index + 1) % StudyMode.values.length];
    });
  }

  String get _modeLabel => switch (_mode) {
        StudyMode.all => tr('전체'),
        StudyMode.hideTh => tr('필리핀어가림'),
        StudyMode.hideKo => tr('뜻가림'),
      };

  Future<void> _load() async {
    final raw =
        await tvBundle.loadString('assets/data/phrases/quick_phrases.json');
    final data = json.decode(raw) as Map<String, dynamic>;
    final cats = (data['categories'] as List?) ?? [];
    if (!mounted) return;
    setState(() {
      _categories = [
        for (final c in cats.whereType<Map>())
          _Category(
            c['id'] as String? ?? '',
            c['name'] as String? ?? '',
            c['emoji'] as String? ?? '💬',
            c['place'] as String? ?? '',
            [
              for (final p in (c['phrases'] as List? ?? []).whereType<Map>())
                _Phrase(
                  p['th'] as String? ?? '',
                  p['roman'] as String? ?? '',
                  p['ko'] as String? ?? '',
                ),
            ],
          ),
      ];
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(tr('바로 문장'),
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            SizedBox(height: 2),
            Text('Mga Pangungusap',
                style: TextStyle(fontSize: 10, letterSpacing: 2)),
          ],
        ),
        actions: [
          const KoReadingToggleAction(),
          IconButton(
            tooltip: trf('외우기 모드: {0} (탭하여 전환)', [_modeLabel]),
            onPressed: _cycleMode,
            icon: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                border: Border.all(
                  color: _mode == StudyMode.all
                      ? AppColors.khramLight
                      : AppColors.kluayMai,
                ),
                borderRadius: BorderRadius.circular(6),
                color: _mode == StudyMode.all
                    ? null
                    : AppColors.kluayMai.withValues(alpha: 0.08),
              ),
              child: Text(
                _modeLabel,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  color: _mode == StudyMode.all
                      ? AppColors.khramLight
                      : AppColors.kluayMai,
                ),
              ),
            ),
          ),
        ],
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.kluayMai))
          : Column(
              children: [
                // L0 상황 지도 — 묶음마다 동네 장소 핀(12-13 사용자 지시, 한국어앱 본보기). 핀을 누르면 그 묶음, 「지도 접기」로 문장 칸을 넓힌다.
                if (_places.isNotEmpty && _showMap)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 560),
                      child: ValueListenableBuilder<int>(
                        valueListenable: MemorizedStore.version,
                        builder: (context, _, _) => L0PlaceMap(
                          places: _places,
                          total: {for (final c in _categories) c.place: 1},
                          done: {for (final c in _categories) if (c.phrases.isNotEmpty && c.phrases.every((p) => MemorizedStore.contains(p.th))) c.place: 1},
                          onTap: (p) {
                            final i = _categories.indexWhere((c) => c.place == p.id);
                            if (i >= 0) setState(() => _catIdx = i);
                          },
                        ),
                      ),
                    ),
                  ),
                if (_places.isNotEmpty)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () => setState(() => _showMap = !_showMap),
                      icon: Icon(_showMap ? Icons.expand_less : Icons.map_outlined, size: 18, color: AppColors.khramLight),
                      label: Text(_showMap ? tr('지도 접기') : tr('동네 지도 보기'), style: const TextStyle(fontSize: 12, color: AppColors.khramLight)),
                    ),
                  ),
                Container(
                  color: AppColors.creamDeep,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: SizedBox(
                    height: 38,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, i) {
                        final c = _categories[i];
                        final selected = i == _catIdx;
                        return GestureDetector(
                          onTap: () => setState(() => _catIdx = i),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: selected
                                  ? AppColors.kluayMai
                                  : AppColors.cream,
                              borderRadius: BorderRadius.circular(19),
                              border: Border.all(
                                color: selected
                                    ? AppColors.kluayMaiDeep
                                    : AppColors.thong.withValues(alpha: 0.6),
                              ),
                            ),
                            child: Text(
                              '${c.emoji} ${showText(c.name)}',
                              style: TextStyle(
                                color: selected
                                    ? AppColors.cream
                                    : AppColors.khram,
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const LaiThaiDivider(height: 10),
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.fromLTRB(16, 10, 16, 24 + bottomInset(context)),
                    itemCount: _categories[_catIdx].phrases.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, i) => _PhraseCard(
                      key: ValueKey(
                          '${_mode.name}_${_categories[_catIdx].phrases[i].th}_$i'),
                      phrase: _categories[_catIdx].phrases[i],
                      mode: _mode,
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class _PhraseCard extends StatefulWidget {
  final _Phrase phrase;
  final StudyMode mode;
  const _PhraseCard({super.key, required this.phrase, this.mode = StudyMode.all});

  @override
  State<_PhraseCard> createState() => _PhraseCardState();
}

class _PhraseCardState extends State<_PhraseCard> {
  bool _revealed = false;

  @override
  Widget build(BuildContext context) {
    final phrase = widget.phrase;
    final study = widget.mode != StudyMode.all;
    final hideTh = widget.mode == StudyMode.hideTh && !_revealed;
    final hideKo = widget.mode == StudyMode.hideKo && !_revealed;

    return ValueListenableBuilder<int>(
      valueListenable: MemorizedStore.version,
      builder: (context, _, _) {
        final memorized = MemorizedStore.contains(phrase.th);
        return InkWell(
          onTap: () {
            if (study && !_revealed) setState(() => _revealed = true);
            TtsService.instance.speak(phrase.th);
          },
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: memorized && study
                  ? AppColors.kluayMai.withValues(alpha: 0.06)
                  : Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: memorized && study
                    ? AppColors.kluayMai
                    : AppColors.thong.withValues(alpha: 0.5),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.khram.withValues(alpha: 0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        hideTh ? '???' : phrase.th,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color:
                              hideTh ? AppColors.khramLight : AppColors.khram,
                          height: 1.4,
                          fontFamilyFallback: AppTheme.fontFallback,
                        ),
                      ),
                      const SizedBox(height: 2),
                      if (!hideTh)
                        KoReadingText(
                          phrase.roman,
                          th: phrase.th,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.kluayMaiDeep,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      const SizedBox(height: 4),
                      Text(
                        hideKo ? '???' : phrase.ko,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.khramLight,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                if (study || memorized)
                  IconButton(
                    tooltip: memorized ? tr('외움 해제') : tr('외웠어요'),
                    onPressed: () => MemorizedStore.toggle(phrase.th),
                    icon: Icon(
                      memorized
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      size: 22,
                      color: memorized
                          ? AppColors.kluayMai
                          : AppColors.khramLight.withValues(alpha: 0.6),
                    ),
                  ),
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.kluayMai.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.kluayMai, width: 0.8),
                  ),
                  child: const Icon(Icons.volume_up,
                      color: AppColors.kluayMai, size: 20),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
