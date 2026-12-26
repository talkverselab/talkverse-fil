import 'package:filipino_universe/services/art_service.dart';
import 'package:filipino_universe/services/content_sync.dart';
import 'package:flutter_test/flutter_test.dart';

/// 회화 그림이 대사보다 앞서가지 않는다 — 줄 i(0부터)·전체 N줄·컷 C장 → 컷 i*C~/N+1 (uk 공용 규칙, 2026-12-26).
void main() {
  List<int> cuts(int total, int n) => [for (var t = 1; t <= total; t++) ArtService.cutNo(t, total, n)];

  test('대사를 컷 수로 고르게 나눈다', () {
    expect(cuts(8, 4), [1, 1, 2, 2, 3, 3, 4, 4]); // 옛 방식과 같음
    expect(cuts(10, 4), [1, 1, 1, 2, 2, 3, 3, 3, 4, 4]);
    expect(cuts(12, 4), [1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4]);
    expect(cuts(14, 4), [1, 1, 1, 1, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4]);
  });

  test('빠진 컷은 가장 가까운 컷', () async {
    ContentSync.instance.sceneIndex['cut_test'] = {1: 'a', 2: 'b', 4: 'd'};
    Future<String?> at(int t) => ArtService.instance.sceneCut('cut_test', t, total: 12);
    expect(await at(3), endsWith('/a'));
    expect(await at(4), endsWith('/b'));
    expect(await at(7), endsWith('/b')); // 3번이 없음
    expect(await at(12), endsWith('/d'));
  });
}
