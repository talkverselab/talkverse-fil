import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// 회화 줄에 단 통째 표현 메모(「필리핀어 = 뜻 · 쓰임」)는 그 표현이 나오는 줄에 있어야 한다(12-26, 185개가 마지막 줄에 몰려 있었다).
void main() {
  List<String> words(String s) => RegExp(r'[a-zñáéíóú0-9{}]+')
      .allMatches(s.toLowerCase().replaceAll(RegExp(r"[’‘']"), ''))
      .map((m) => m[0]!)
      .where((w) => w != 'po')
      .toList();

  test('메모의 표현이 그 줄에 차례대로 나온다', () {
    // 꼴이 바뀌어 낱말로는 안 맞는 둘(뜻은 맞음): kasi akong · bang
    const same = {'l3_tr_09#3', 'l3_fr_13#2'};
    final bad = <String>[];
    var n = 0;
    for (final f in Directory('assets/data/dialogues').listSync(recursive: true).whereType<File>().where((f) => RegExp(r'/R\d/').hasMatch(f.path) && f.path.endsWith('.json'))) {
      final d = json.decode(f.readAsStringSync()) as Map<String, dynamic>;
      for (final t in (d['turns'] as List).cast<Map<String, dynamic>>()) {
        for (final line in (t['note'] as String? ?? '').split('\n').where((l) => l.isNotEmpty)) {
          n++;
          final have = words(t['th'] as String);
          var from = 0;
          for (final w in words(line.split(' = ').first)) {
            final k = have.indexOf(w, from);
            if (k < 0) {
              if (!same.contains('${d['id']}#${t['num']}')) bad.add('${d['id']}#${t['num']} $line');
              break;
            }
            from = k + 1;
          }
        }
      }
    }
    expect(n, 450);
    expect(bad, isEmpty);
  });

  test('제목·메모는 그림글자를 붙이기 전에 옮긴다(붙인 뒤에는 번역을 못 찾아 한국어가 나온다)', () {
    for (final f in Directory('lib').listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart'))) {
      expect(RegExp(r"Text\('[^']*\$\{(d|t|dialogue)\.(title|note|ko)\}").hasMatch(f.readAsStringSync()), isFalse, reason: f.path);
    }
  });
}
