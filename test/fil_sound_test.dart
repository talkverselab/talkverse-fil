import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:filipino_universe/core/fil_ready.dart';
import 'package:filipino_universe/screens/fil_sound_screen.dart';

void main() {
  testWidgets('알파벳과 발음 — 폰 폭·좁은 칸에서 넘치지 않고 글자 28개와 ng 설명이 보인다', (t) async {
    for (final w in [320.0, 390.0, 460.0]) {
      t.view.physicalSize = Size(w, 800);
      t.view.devicePixelRatio = 1;
      await t.pumpWidget(MaterialApp(key: ValueKey(w), home: const FilSoundScreen()));
      expect(find.text('NG'), findsOneWidget);
      expect(find.text('Ñ'), findsOneWidget);
      await t.scrollUntilVisible(find.text('ngayon'), 300);
      expect(t.takeException(), isNull);
      await t.scrollUntilVisible(find.text('mag-text'), 300);
      expect(t.takeException(), isNull);
    }
    addTearDown(t.view.reset);
  });

  test('열린 메뉴 — 필리핀어로 바뀐 것만', () {
    expect(isFilReady('sound'), isTrue);
    expect(isFilReady(''), isFalse); // 열쇠 없는 메뉴(태국 글자·성조 등)는 늘 숨김
    expect(isFilReady('dialogue'), isTrue); // 회화 150편(12-08)
    expect(isFilReady('story'), isFalse); // 학습 탭(옛 스토리)은 태국어 자료라 숨김
  });
}
