import 'package:flutter/material.dart' hide Text;
import 'package:flutter_tts/flutter_tts.dart';

import '../core/l10n.dart';
import '../core/platform.dart';
import '../core/theme.dart';
import '../core/tr_text.dart';

/// 알파벳과 발음 — 필리핀어는 라틴 문자를 쓰고 성조가 없다. 글자표는 짧게, 한국어 화자가 놓치는
/// 세 가지(강세 · 끊는 소리 · ng)를 예와 함께 듣는다. 낱말을 누르면 기기 음성(fil-PH)으로 읽는다.
/// 강세 자리는 대문자로 적는다(실제 표기에는 강세 표시가 없다).
class FilSoundScreen extends StatefulWidget {
  const FilSoundScreen({super.key});

  @override
  State<FilSoundScreen> createState() => _FilSoundScreenState();
}

/// (필리핀어, 읽기(강세 = 대문자), 한글 독음, 뜻)
typedef _Ex = (String, String, String, String);

class _Part {
  final String title;
  final String body;
  final List<_Ex> ex;
  const _Part(this.title, this.body, this.ex);
}

const _letters = [
  'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'Ñ', 'NG', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', //
];

/// 빌려 온 말·이름에만 주로 나오는 여덟 글자
const _loanLetters = {'C', 'F', 'J', 'Ñ', 'Q', 'V', 'X', 'Z'};

const _parts = <_Part>[
  _Part(
    '적힌 대로 읽는다',
    '모음은 a·e·i·o·u 다섯 개뿐이고 언제나 같은 소리다(아·에·이·오·우). 모음이 나란히 오면 하나로 합치지 않고 따로따로 읽는다.',
    [
      ('salamat', 'saLAmat', '살라맛', '고마워요'),
      ('maganda', 'maganDA', '마간다', '예쁘다 · 좋다'),
      ('aalis', 'a-aLIS', '아알리스', '떠날 거다'),
      ('saan', 'sa-AN', '사안', '어디'),
      ('maaari', 'ma-A-a-ri', '마아아리', '~해도 된다'),
    ],
  ),
  _Part(
    'p · t · k 는 숨을 빼고',
    'p·t·k 는 숨소리 없이 짧게 낸다. 한국어 ㅍ·ㅌ·ㅋ 보다 ㅃ·ㄸ·ㄲ 에 가깝다. r 은 혀끝으로 한 번 치는 소리(「라」의 ㄹ)다.',
    [
      ('tao', 'TA-o', '따오', '사람'),
      ('kape', 'kaPE', '까페', '커피'),
      ('pera', 'PEra', '뻬라', '돈'),
      ('Pilipinas', 'piliPInas', '삘리삐나스', '필리핀'),
      ('araw', 'Araw', '아라우', '해 · 날'),
    ],
  ),
  _Part(
    'ng — 한 글자, 낱말 첫머리에도 온다',
    'ng 는 「강」의 받침 ㅇ 소리 하나다. 한국어에는 없는 자리, 곧 낱말 맨 앞에도 온다 — 「응」을 아주 짧게 붙였다가 바로 모음으로 넘어간다. 조사 ng 는 「낭」, mga 는 「망아」로 읽는다(적는 법만 짧다).',
    [
      ('ngayon', 'ngaYON', '(응)아욘', '지금 · 오늘'),
      ('ngiti', 'ngiTI', '(응)이띠', '미소'),
      ('pangalan', 'paNGAlan', '빵알란', '이름'),
      ('ng', 'nang', '낭', '~의 (조사)'),
      ('mga', 'maNGA', '망아', '~들 (여럿 표시)'),
      ('sanggol', 'sangGOL', '상골', '아기 (ng + g)'),
    ],
  ),
  _Part(
    '강세가 뜻을 가른다',
    '성조는 없지만 어느 마디를 세고 길게 내느냐로 뜻이 갈린다. 글자로는 똑같이 적으므로 낱말마다 강세를 함께 외운다. 이 앱은 강세 마디를 대문자로 보인다.',
    [
      ('bukas', 'BUkas', '부까스', '내일'),
      ('bukas', 'buKAS', '부까스', '열려 있다'),
      ('gabi', 'gaBI', '가비', '밤'),
      ('gabi', 'GAbi', '가비', '토란'),
      ('aso', 'Aso', '아소', '개'),
      ('aso', 'aSO', '아소', '연기'),
      ('puno', 'PUno', '뿌노', '나무'),
      ('puno', 'puNO', '뿌노', '가득 차다'),
      ('hapon', 'HApon', '하뽄', '오후'),
      ('Hapon', 'haPON', '하뽄', '일본 사람'),
    ],
  ),
  _Part(
    '끊는 소리 — 목을 탁 닫는다',
    '모음으로 끝나는 낱말 가운데 끝에서 목을 탁 닫는 것이 있다(「앗!」 하고 끊을 때의 그 닫힘). 글자에는 안 보인다. 낱말 가운데에서는 붙임표(-)가 이 끊김을 알려 준다. 모음과 모음 사이도 살짝 끊는다.',
    [
      ('hindi', 'hinDIʼ', '힌디ʼ', '아니다'),
      ('wala', 'waLAʼ', '왈라ʼ', '없다'),
      ('bata', 'BAtaʼ', '바따ʼ', '아이'),
      ('oo', 'Oʼo', '오ʼ오', '응 · 네'),
      ('mag-aral', 'mag-Aral', '막ʼ아랄', '공부하다'),
      ('pag-ibig', 'pag-Ibig', '빡ʼ이빅', '사랑'),
    ],
  ),
  _Part(
    '두 글자가 한 소리',
    'iy·y 가 붙으면 소리가 바뀐다. 말할 때는 siya 를 「샤」, diyan 을 「쟌」으로 줄여 낸다. ts 는 ㅊ, dy 는 ㅈ 소리다.',
    [
      ('siya', 'sya', '샤', '그 사람'),
      ('diyan', 'dyan', '쟌', '거기'),
      ('tiyan', 'tyan', '쨘', '배(몸)'),
      ('tsokolate', 'tsokoLAte', '쪼꼴라떼', '초콜릿'),
      ('dyip', 'dyip', '집', '지프니'),
      ('niyog', 'nyog', '뇩', '코코넛'),
    ],
  ),
  _Part(
    '영어를 섞어 쓸 때',
    '일상 대화에는 영어 낱말이 많이 섞인다. 영어 동사에 필리핀어 접사를 붙일 때는 붙임표로 잇고, 영어 부분은 영어 소리 그대로 읽는다.',
    [
      ('mag-text', 'mag-TEXT', '막 텍스트', '문자를 보내다'),
      ('nag-drive', 'nag-DRIVE', '낙 드라이브', '운전했다'),
      ('i-send', 'i-SEND', '이 센드', '보내다'),
      ('na-late', 'na-LATE', '나 레이트', '늦었다'),
    ],
  ),
];

class _FilSoundScreenState extends State<FilSoundScreen> {
  final FlutterTts _tts = FlutterTts();
  bool _ready = false;

  Future<void> _say(String text) async {
    try {
      if (!_ready) {
        if (isIOS) await _tts.setSharedInstance(true);
        await _tts.setLanguage('fil-PH');
        await _tts.setSpeechRate(0.42);
        _ready = true;
      }
      await _tts.stop();
      await _tts.speak(text);
    } catch (_) {
      // 기기에 필리핀어 음성이 없으면 소리 없이 넘어간다
    }
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.creamDeep,
      appBar: AppBar(title: Text(tr('알파벳과 발음'), style: const TextStyle(fontWeight: FontWeight.w800))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          _card(
            title: tr('글자 28'),
            body: tr('영어 알파벳 26자에 Ñ 와 NG 를 더한 28자다. 글자 이름은 영어처럼 부른다(Ñ 는 「에녜」, NG 는 「엔지」). 옅게 칠한 여덟 글자는 빌려 온 말과 이름에 주로 나온다.'),
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final l in _letters)
                  Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _loanLetters.contains(l) ? AppColors.cream : AppColors.kluayMaiLight,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.thong),
                    ),
                    child: Text(l, style: TextStyle(fontSize: l.length > 1 ? 15 : 18, fontWeight: FontWeight.w800, color: _loanLetters.contains(l) ? AppColors.thongDeep : AppColors.khram)),
                  ),
              ],
            ),
          ),
          for (final p in _parts)
            _card(
              title: tr(p.title),
              body: tr(p.body),
              child: Column(children: [for (final e in p.ex) _row(e)]),
            ),
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              tr('낱말을 누르면 기기 음성으로 읽어 줍니다. 기기에 필리핀어 음성이 없으면 소리가 나지 않아요.'),
              style: const TextStyle(fontSize: 11, color: AppColors.thongDeep),
            ),
          ),
        ],
      ),
    );
  }

  Widget _card({required String title, required String body, required Widget child}) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.thong),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.khram)),
            const SizedBox(height: 6),
            Text(body, style: const TextStyle(fontSize: 13, height: 1.55, color: AppColors.khramLight)),
            const SizedBox(height: 10),
            child,
          ],
        ),
      );

  Widget _row(_Ex e) => InkWell(
        onTap: () => _say(e.$1),
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 2),
          child: Row(
            children: [
              const Icon(Icons.volume_up_outlined, size: 18, color: AppColors.kluayMai),
              const SizedBox(width: 8),
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(e.$1, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.khram)),
                    Text(UiLang.isKo ? '${e.$2} · ${e.$3}' : e.$2, // 한글 독음은 한국어 화면에서만(NOTICES 10:45)
                         style: const TextStyle(fontSize: 12, color: AppColors.thongDeep)),
                  ],
                ),
              ),
              Expanded(
                flex: 4,
                child: Text(tr(e.$4), textAlign: TextAlign.right, style: const TextStyle(fontSize: 13, color: AppColors.khramLight)),
              ),
            ],
          ),
        ),
      );
}
