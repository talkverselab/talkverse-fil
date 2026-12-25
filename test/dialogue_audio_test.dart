import 'package:filipino_universe/services/content_sync.dart';
import 'package:filipino_universe/services/dialogue_audio.dart';
import 'package:filipino_universe/services/dialogue_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('녹음 글 ↔ 원고 대조 — 부호·대소문자·이름 자리 무시, 대사가 바뀌면 안 맞음', () {
    expect(audioFitsScript('Kumusta ka?', 'Kumusta ka?'), isTrue);
    expect(audioFitsScript("Sabi ko sa 'yo e", 'Sabi ko sa ’yo, e!'), isTrue);
    expect(audioFitsScript('Alex po.', '{name} po.'), isTrue);
    expect(audioFitsScript('Hoy, Stella! Kumain ka na ba?', 'Hoy, {name}! Kumain ka na ba?'), isTrue);
    expect(audioFitsScript('Ang itim mo na nga, o!', 'Halatang nag-beach ka, o!'), isFalse);
    // 낱말 수가 같고 낱말만 바뀐 줄 · 낱말이 하나 더 붙은 줄도 잡는다
    expect(audioFitsScript('Tara, kain tayo!', 'Tara, inom tayo!'), isFalse);
    expect(audioFitsScript('Sanay na kami.', 'Sanay na sila.'), isFalse);
    expect(audioFitsScript('Kumain ka na ba?', 'Kumain ka na?'), isFalse);
    expect(audioFitsScript('Alex, sanay na.', '{name}, tama na.'), isFalse);
    expect(audioFitsScript('Mag-beach tayo', 'Magbeach  tayo.'), isTrue);
  });

  test('화면 글 — 녹음 글이 원고와 같을 때만 녹음 글, 다르면 원고', () {
    final d = Dialogue.fromJson({
      'id': 'x1',
      'turns': [
        {'num': 1, 'th': 'Tara, {name}!', 'ko': '가자, {name}!'},
        {'num': 2, 'th': 'Tara, inom tayo!', 'ko': '마시러 가자!'},
      ],
    });
    AudioLine a(String text, String ko) => AudioLine('k', 0, text, '', '', ko);
    final m = {'m': a('Tara, Alex!', '가자, 알렉스!'), 'f': a('Tara, Alex!', '가자, 알렉스!')};
    final n = {'m': a('Tara, kain tayo!', '먹으러 가자!'), 'f': a('Tara, kain tayo!', '먹으러 가자!')};
    ContentSync.instance.audioIndex['x1'] = {1: m, 2: n};
    addTearDown(() => ContentSync.instance.audioIndex.remove('x1'));
    expect([d.view(d.turns[0]).th, d.view(d.turns[0]).ko], ['Tara, Alex!', '가자, 알렉스!']);
    expect([d.view(d.turns[1]).th, d.view(d.turns[1]).ko], ['Tara, inom tayo!', '마시러 가자!']);
  });
}
