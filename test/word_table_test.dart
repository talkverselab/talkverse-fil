import 'dart:convert';
import 'dart:io';

import 'package:filipino_universe/core/l10n.dart';
import 'package:filipino_universe/core/ui_lang.dart';
import 'package:flutter_test/flutter_test.dart';

/// 낱말 표(사용자 결정 12-26): 거친 말은 카드에 없고, 읽기는 한글이며, 모든 뜻이 20개 언어로 번역돼 있다.
void main() {
  final words = ((json.decode(File('assets/data/wordsets/fil_cliff_words.json').readAsStringSync()) as Map)['words'] as List).cast<Map<String, dynamic>>();

  test('거친 말이 카드에 없다', () {
    expect({for (final w in words) w['w']}.intersection({'puta', 'gago', 'lintik', 'tanga'}), isEmpty);
  });

  test('읽기는 한글 — 「뇬」으로 적지 않는다', () {
    expect([for (final w in words) if (RegExp('[A-Za-z]|뇬|^\$').hasMatch(w['rd'] as String)) w['w']], isEmpty);
    expect(words.firstWhere((w) => w['w'] == 'niyon')['rd'], '니욘');
  });

  test('모든 뜻에 번역이 있다', () {
    final ui = ((json.decode(File('data/i18n/ui_src.json').readAsStringSync()) as Map)['s'] as List).toSet();
    var n = 0;
    for (final d in Directory('data/i18n/content_tr').listSync().whereType<Directory>()) {
      final f = File('${d.path}/words.json');
      if (!f.existsSync()) continue; // 필리핀어 화면은 뜻 번역이 없다
      n++;
      final keys = <Object?>{...ui};
      for (final p in d.listSync().whereType<File>()) {
        if (RegExp(r'(newconv_\w+|words|phrases|grammar|sense)\.json$').hasMatch(p.path)) keys.addAll((json.decode(p.readAsStringSync()) as Map).keys);
      }
      expect([for (final w in words) if (!keys.contains(w['ko'])) w['w']], isEmpty, reason: d.path);
    }
    expect(n, 20);
  });

  test('낱말 뜻은 글자가 같은 화면 문구에 가리지 않는다(회사 = company, 화면 문구는 Office)', () {
    final ui = UiLang.parse(File('assets/data/i18n/en.json').readAsStringSync());
    final means = (json.decode(File('data/i18n/content_tr/en/words.json').readAsStringSync()) as Map).cast<String, String>();
    UiLang.debugSet('en', ui, content: json.encode({'s': means}));
    addTearDown(() => UiLang.debugSet('ko', const {}));
    expect(showText('회사'), 'Office');
    expect([for (final w in words) if (showMeaning(w['ko'] as String) != means[w['ko']]) w['w']], isEmpty);
    expect(File('lib/screens/word_freq_screen.dart').readAsStringSync(), contains('showMeaning(w.ko)'));
  });
}
