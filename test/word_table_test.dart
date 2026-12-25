import 'dart:convert';
import 'dart:io';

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
}
