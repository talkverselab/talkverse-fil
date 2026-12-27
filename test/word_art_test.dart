import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:filipino_universe/services/art_service.dart';

/// 낱말 그림은 낱말이 정확히 맞을 때만 — 순위가 같거나 글자 일부만 겹치는 다른 낱말의 그림을 붙이지 않는다(미얀마어앱에서 옮김, 12-27).
void main() {
  test('그림이 없는 낱말에는 그림을 붙이지 않는다', () async {
    final art = ArtService.instance
      ..setForTest(json.encode({
        'base': 'https://x/art/',
        'items': [
          {'word': 'kanin', 'rank': 1, 'key_512': 'm.webp'},
        ],
      }));
    expect(await art.urlFor('kanin'), 'https://x/art/m.webp');
    expect(await art.urlFor('ako'), isNull);
    expect(art.urlForSync('ako'), isNull);
    expect((await art.urlInText('Kumain ako ng kanin.'))?.value, 'https://x/art/m.webp');
    expect(await art.urlInText('kaninan'), isNull); // 일부만 겹침
  });
}
