import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:filipino_universe/core/embed_env.dart';

/// 기기 저장 이름 — 통합 앱에서 다른 언어(특히 바탕이 된 태국어앱)와 같은 파일·폴더를 쓰지 않는다.
void main() {
  late Directory root;
  setUp(() => root = Directory.systemTemp.createTempSync('fil_store'));
  tearDown(() {
    embedded = false;
    root.deleteSync(recursive: true);
  });
  void seed() {
    File('${root.path}/th_x.json').writeAsStringSync('old');
    File('${root.path}/th/script/state.json')
      ..createSync(recursive: true)
      ..writeAsStringSync('old');
  }

  test('단독 앱: 옛 th 이름을 한 번 옮긴다', () {
    seed();
    expect(File(adoptLegacy(root.path, 'th_x.json', 'fil_x.json')).readAsStringSync(), 'old');
    expect(File('${adoptLegacy(root.path, 'th', packageStore)}/script/state.json').readAsStringSync(), 'old');
    expect(root.listSync().map((e) => e.path.split('/').last).toSet(), {'fil_x.json', 'fil'});
  });

  test('이미 새 이름이 있으면 옛것으로 덮지 않는다', () {
    seed();
    File('${root.path}/fil_x.json').writeAsStringSync('new');
    expect(File(adoptLegacy(root.path, 'th_x.json', 'fil_x.json')).readAsStringSync(), 'new');
  });

  test('통합 앱: 태국어 파일·폴더를 건드리지 않는다', () {
    seed();
    embedded = true;
    expect(File(adoptLegacy(root.path, 'th_x.json', 'fil_x.json')).existsSync(), isFalse);
    expect(Directory(adoptLegacy(root.path, 'th', packageStore)).existsSync(), isFalse);
    expect(File('${root.path}/th_x.json').readAsStringSync(), 'old');
    expect(File('${root.path}/th/script/state.json').existsSync(), isTrue);
  });

  test('lib 에 th_ 저장 이름이 남지 않는다', () {
    final bad = RegExp(r"path\}/th|'th_i18n|SharedPreferences\.getInstance");
    const ok = {'lib/core/prefs.dart', 'lib/usage_log.dart', 'lib/data/purchase.dart'}; // 접두를 붙이는 곳 · 언어 코드가 든 키 · 전 언어 공용 이용권
    final hits = [
      for (final f in Directory('lib').listSync(recursive: true).whereType<File>())
        if (f.path.endsWith('.dart') && !ok.contains(f.path))
          for (final l in f.readAsLinesSync())
            if (!l.contains('adoptLegacy(') && bad.hasMatch(l)) '${f.path}: $l', // adoptLegacy = 옮길 옛 이름
    ];
    expect(hits, isEmpty);
  });

  test('묶음 그림·자료는 통합 앱에서도 찾는 경로로 읽는다', () {
    // 맨 경로로 읽으면 단독 앱은 멀쩡하고 통합 앱에서만 비거나 대신 그림이 나온다(uk 공지 12-25 ⑦)
    final bad = RegExp(r"(Image\.asset|AssetImage|rootBundle\.\w+)\((?!\s*assetPath\()");
    final hits = [
      for (final f in Directory('lib').listSync(recursive: true).whereType<File>())
        if (f.path.endsWith('.dart'))
          for (final m in bad.allMatches(f.readAsStringSync())) '${f.path}: ${m[0]}',
    ];
    expect(hits, isEmpty);
    embedded = true;
    expect(assetPath('assets/images/map/l0_town.jpg'), 'packages/filipino_universe/assets/images/map/l0_town.jpg');
  });
}
