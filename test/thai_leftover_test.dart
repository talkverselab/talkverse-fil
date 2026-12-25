import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// 바탕이 된 태국어앱의 흔적이 다시 들어오지 않는지(12-25 정리).
void main() {
  final thai = RegExp('[\u0E00-\u0E7F]');

  test('코드에 태국 글자가 없다(화면 언어 이름 「ไทย」만 예외)', () {
    final hits = [
      for (final f in Directory('lib').listSync(recursive: true).whereType<File>())
        if (f.path.endsWith('.dart'))
          for (final l in f.readAsLinesSync())
            if (thai.hasMatch(l) && !l.contains("('th', 'ไทย'")) '${f.path}: ${l.trim()}',
    ];
    expect(hits, isEmpty);
  });

  test('묶음 자료 — 태국어 번역본 말고는 태국 글자도 th_ 이름도 없다', () {
    final hits = [
      for (final f in Directory('assets').listSync(recursive: true).whereType<File>())
        if (f.path.split('/').last.startsWith('th_') ||
            (f.path.endsWith('.json') && f.path != 'assets/data/i18n/th.json' && thai.hasMatch(f.readAsStringSync())))
          f.path,
    ];
    expect(hits, isEmpty);
  });

  test('화면 문구에 「태국어」·방콕이 없다', () {
    final hits = [
      for (final f in Directory('lib').listSync(recursive: true).whereType<File>())
        if (f.path.endsWith('.dart') && !f.path.endsWith('core/ui_lang.dart'))
          for (final l in f.readAsLinesSync())
            if (RegExp(r"'[^']*(태국|방콕)[^']*'").hasMatch(l) && !l.contains("'태국어': ") && !l.trim().startsWith('//')) '${f.path}: ${l.trim()}',
    ];
    expect(hits, isEmpty);
  });
}
