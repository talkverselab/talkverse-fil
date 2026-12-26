#!/usr/bin/env python3
"""필리핀어 → 한글 독음(규칙). 알파벳과 발음 화면과 같은 적기: p·t·k = ㅃ·ㄸ·ㄲ, ng = 받침 ㅇ, 모음 사이 l = ㄹㄹ.

  python3 tools/rd_fil.py "Kumusta ka?"        # 한 줄 보기
  python3 tools/rd_fil.py --fill               # 회화(assets/data/dialogues/R*/…)·절벽 단어의 rd 칸을 채운다
영어 낱말(c·f·j·q·v·x·z 가 든 것, ENG 목록, 문장 가운데 대문자 이름)은 옮기지 않고 로마자 그대로 둔다. 강세·끊는 소리는 적지 않는다.
"""
import json, re, sys, glob
from pathlib import Path
R = Path(__file__).resolve().parents[1]
CHO = 'ㄱㄲㄴㄷㄸㄹㅁㅂㅃㅅㅆㅇㅈㅉㅊㅋㅌㅍㅎ'; JUNG = 'ㅏㅐㅑㅒㅓㅔㅕㅖㅗㅘㅙㅚㅛㅜㅝㅞㅟㅠㅡㅢㅣ'; JONG = ' ㄱㄲㄳㄴㄵㄶㄷㄹㄺㄻㄼㄽㄾㄿㅀㅁㅂㅄㅅㅆㅇㅈㅊㅋㅌㅍㅎ'
ON = {'b': 'ㅂ', 'd': 'ㄷ', 'g': 'ㄱ', 'h': 'ㅎ', 'k': 'ㄲ', 'l': 'ㄹ', 'm': 'ㅁ', 'n': 'ㄴ', 'p': 'ㅃ', 'r': 'ㄹ', 's': 'ㅅ', 't': 'ㄸ', 'C': 'ㅉ', 'J': 'ㅈ', 'N': 'ㅇ', '': 'ㅇ'}
VW = {'a': 'ㅏ', 'e': 'ㅔ', 'i': 'ㅣ', 'o': 'ㅗ', 'u': 'ㅜ', 'ya': 'ㅑ', 'ye': 'ㅖ', 'yi': 'ㅣ', 'yo': 'ㅛ', 'yu': 'ㅠ', 'wa': 'ㅘ', 'we': 'ㅞ', 'wi': 'ㅟ', 'wo': 'ㅝ', 'wu': 'ㅜ'}
CODA = {'p': 'ㅂ', 'b': 'ㅂ', 't': 'ㅅ', 'k': 'ㄱ', 'g': 'ㄱ', 'm': 'ㅁ', 'n': 'ㄴ', 'N': 'ㅇ', 'l': 'ㄹ'}
TAIL = {'s': '스', 'r': '르', 'd': '드', 'w': '우', 'y': '이', 'C': '츠', 'J': '지'}   # 받침으로 못 적는 끝소리는 한 글자로
WHOLE = {'ng': '낭', 'mga': '망아', 'okay': '오케이', 'ok': '오케이', 'sorry': '쏘리', 'hello': '헬로', 'hi': '하이', 'bye': '바이', 'sir': '써', "ma'am": '맴', 'text': '텍스트',
         'niyon': '니욘', 'opinyon': '오삔욘',   # 규칙대로면 「뇬」 — 욕처럼 보인다(사용자 결정 12-26)
         'giyera': '기예라', 'biyenan': '비예난', 'filipino': '필리삐노', 'filipina': '필리삐나'}
# 회화에 섞인 영어(와 한국어) 낱말 — 필리핀에서 실제로 내는 소리로(12-26). 필리핀어로 굳어 철자대로 읽는 말(motor, normal, promo …)은 넣지 않는다.
_EN = '''abroad 어브로드 absent 압센트 ad 애드 aileen 아일린 area 에리아 assignment 어사인먼트 bakery 베이커리 bank 뱅크 basketball 바스켓볼 batt 뱃 bell 벨 bellboy 벨보이 blood 블러드 book 북 break 브레이크 brown 브라운 budget 버짓 building 빌딩
days 데이즈 deadline 데드라인 delay 딜레이 delayed 딜레이드 delete 딜리트 dengue 뎅게 dennis 데니스 deposit 디파짓 dine 다인 dollars 달러스 dolphin 돌핀 don't 돈트 dorm 돔 down 다운 dried 드라이드 drinks 드링크스 drowsy 드라우지 dues 듀스 duty 듀티
earplugs 이어플러그스 eight 에이트 eighteen 에이틴 eighty 에이티 embassy 엠바시 enroll 엔롤 episode 에피소드 globe 글로브 goal 골 good 굿 grammar 그래머 guard 가드 gym 짐 hallway 홀웨이 happy 해피 hiking 하이킹 hmm 흠 honest 어니스트 honesty 어니스티 hopping 호핑 horror 호러 hotline 핫라인 hundred 헌드레드
idea 아이디어 initial 이니셜 instant 인스턴트 interior 인테리어 internet 인터넷 island 아일랜드 keyboard 키보드 kristine 크리스틴 labor 레이버 landlady 랜드레이디 lane 레인 language 랭귀지 laptop 랩톱 large 라지 last 라스트 latte 라떼 leader 리더 least 리스트 less 레스 library 라이브러리 list 리스트 lobby 로비 logbook 로그북 lowbat 로우뱃
mangoes 망고스 mark 마크 marketing 마케팅 meal 밀 medium 미디엄 messenger 메신저 meters 미터스 miguel 미겔 milk 밀크 minimum 미니멈 minute 미닛 minutes 미니츠 mmm 음 morning 모닝 mylene 마일린 network 네트워크 nine 나인 ninety 나인티 noodles 누들스 note 노트 nurse 너스 or 오어 orange 오렌지 ordinary 오디너리 original 오리지널
pages 페이지스 paper 페이퍼 part 파트 pass 패스 passport 패스포트 password 패스워드 payment 페이먼트 pearl 펄 people 피플 per 퍼 pink 핑크 plan 플랜 plankton 플랑크톤 player 플레이어 point 포인트 pop 팝 post 포스트 power 파워 present 프레젠트 presentation 프레젠테이션 print 프린트 printer 프린터 promise 프라미스 promote 프로모트 propose 프로포즈
rate 레이트 rebooking 리부킹 regular 레귤러 renew 리뉴 reply 리플라이 restart 리스타트 resume 레주메 rider 라이더 rubber 러버 rudy 루디 sales 세일즈 sample 샘플 samgyupsal 삼겹살 saranghae 사랑해 see 시 single 싱글 skyway 스카이웨이 slides 슬라이즈 smart 스마트 snorkel 스노클 spaghetti 스파게티 speaking 스피킹 spell 스펠 street 스트리트 stress 스트레스 stressed 스트레스트 student 스튜던트 studio 스튜디오 sugar 슈거 suggestion 서제스천 summer 서머 sunset 선셋 sweet 스위트
tea 티 ten 텐 terminal 터미널 tess 테스 timer 타이머 times 타임스 tissue 티슈 tony 토니 tower 타워 trial 트라이얼 tteokbokki 떡볶이 tuesday 튜스데이 twenty 트웬티 two 투 union 유니온 unlimited 언리미티드 waiting 웨이팅 wallet 월렛 warranty 워런티 website 웹사이트 week 위크 work 워크 worrying 워링 year 이어 years 이어스'''.split()
WHOLE.update(zip(_EN[::2], _EN[1::2]))
V = 'aeiou'


def syl(c, v, j=' '): return chr(0xAC00 + CHO.index(c) * 588 + JUNG.index(v) * 28 + JONG.index(j))


def word(w):
    w = w.lower().replace('ñ', 'ny').replace('’', "'")
    if w in WHOLE: return WHOLE[w]
    w = w.replace('ng', 'N').replace('ts', 'C').replace('dy', 'J')
    w = re.sub(r'diy(?=[aeiou])', 'Jy', w); w = re.sub(r'tiy(?=[aeiou])', 'Cy', w)   # diyan → 쟌, tiyan → 쨘
    w = re.sub(r'(?<=[^aeiouh])iy(?=[aeiou])', 'y', w)         # siya → 샤, niya → 냐 (h 뒤는 줄이지 않는다: hiya → 히야)
    out, i, n = [], 0, len(w)   # out = [초, 중, 종] 묶음 또는 낱글자
    while i < n:
        ch = w[i]
        if ch in "'’": i += 1; continue
        on = ''
        if ch not in V and ch not in 'yw':
            on = ch; i += 1
        g = ''
        if i < n and w[i] in 'yw' and i + 1 < n and w[i + 1] in V: g = w[i]; i += 1
        if i < n and w[i] in V:
            v = VW[g + w[i]]; i += 1
            if on == 'N' and not out: out.append('(응)'); on = ''
            elif on == 'N' and isinstance(out[-1], list) and out[-1][2] == ' ': out[-1][2] = 'ㅇ'; on = ''
            elif on == 'l' and out and isinstance(out[-1], list) and out[-1][2] == ' ': out[-1][2] = 'ㄹ'
            if on not in ON: return None
            out.append([ON[on], v, ' '])
        elif on:            # 모음이 안 따르는 자음 = 앞 마디의 받침, 아니면 ㅡ 를 붙인 한 글자
            if i + 1 < n and w[i + 1] in V and ((w[i] == 'r' and on in 'ptkbd') or (w[i] == 'l' and (on in 'pb' or on == 'k' and (not out or 'reklam' in w)))): out.append([ON[on], 'ㅡ', ' '])   # tr·pr·br… = 뜨라·쁘라, 가운데 pl·bl = 쁠라·블라(eroplano 에로쁠라노). kl 은 토박이말이 끊어 읽어(ak-lat) 받침으로 두고 reklamo 만 예외
            elif on in CODA and out and isinstance(out[-1], list) and out[-1][2] == ' ': out[-1][2] = CODA[on]
            elif on in TAIL: out.append(TAIL[on])
            elif on == 'h': pass
            elif on in ON: out.append([ON[on], 'ㅡ', ' '])
            else: return None
        else:               # 모음이 안 따르는 y·w
            out.append(TAIL[w[i]]); i += 1
    return ''.join(syl(*x) if isinstance(x, list) else x for x in out)


def eng_set():
    s = set()
    p = R / 'data/cliff/fil_lemma_ko.tsv'
    if p.exists(): s = {l.split('\t')[1] for l in p.read_text(encoding='utf-8').splitlines() if l.split('\t')[4] == '외래'}
    return s | set('''the and you my your is are of for with in on it this that take out order late drive send bill menu card airport english nice meet excuse me
like love make made name same came game phone home time fine line online site store more sure place face page price sale safe life wife live give move done gone come
kangaroo some one use close share care here there where were true blue due issue schedule traffic mall grab load wifi email message update free please thanks thank'''.split())


ENG = eng_set()


def known_set():
    """회화·낱말 표에 소문자로 나오는 필리핀어 낱말 — 문장 가운데 대문자로 적힌 말(Sige, Magandang)이 이름인지 가린다."""
    s = set()
    for f in glob.glob(str(R / 'data/newconv/review/l?.txt')):
        for l in Path(f).read_text(encoding='utf-8').splitlines():
            a = l.split('|')
            if len(a) >= 2 and a[0] in 'AB': s.update(re.findall(r"\b[a-z][a-z'’]+", a[1]))
    p = R / 'data/cliff/fil_lemma_ko.tsv'
    if p.exists(): s.update(l.split('\t')[1] for l in p.read_text(encoding='utf-8').splitlines())
    return s


KNOWN = known_set()
PROPER = set('''tagalog pilipinas pilipino pilipina filipino maynila manila makati korea koreano koreana diyos pasko pinoy pinay cebu cubao lola lolo mama papa nanay tatay ate kuya tita tito
lunes martes miyerkules huwebes biyernes sabado linggo enero pebrero marso abril mayo hunyo hulyo agosto setyembre oktubre nobyembre disyembre boracay palawan davao baguio tagaytay quiapo edsa'''.split())   # 대문자로 적지만 필리핀어 소리로 읽는 말


def is_eng(t, first):
    l = t.lower()
    if l in PROPER: return False
    if len(t) > 2 and t.isupper() and l not in KNOWN: return True   # MRT·ATM
    return bool(re.search('[cfjqvxz]|th|sh|ck|wh|ou', l)) or l in ENG or (t[0].isupper() and not first and l not in KNOWN)


def line(s):
    out, first = [], True
    s = re.sub(r'\b(three|six|one) to (five|ten)\b', r'\1 투 \2', s)   # 영어 to — 필리핀어 ’to(또)와 가린다
    s = re.sub(r'\ba (day|month|week)\b', r'어 \1', s)   # 영어 a — 감탄사 a(아)와 가린다
    for tok in re.findall(r"\b[ap]\.m\.|[A-Za-zñÑ'’\-]+|[^A-Za-zñÑ'’\-]+", s):
        if re.fullmatch(r'[ap]\.m\.', tok): out.append(tok); first = False; continue
        if not re.match(r"['’]?[A-Za-zñÑ]", tok): out.append(tok); first = first or bool(re.search('[.!?]', tok)); continue
        parts = tok.split('-')
        rd = []
        for p in parts:
            if not p: continue
            p = p.strip("'’")
            if not p: continue
            r = None if is_eng(p, first) and p.lower().replace('’', "'") not in WHOLE else word(p)
            rd.append(r if r else p)
        # 붙임표: 한글끼리는 붙여 쓰고(막아랄), 로마자가 끼면 띄운다(막 text)
        out.append(''.join(rd) if all(re.match('[가-힣(]', x) for x in rd) else ' '.join(rd)); first = False
    return ''.join(out)


def fill():
    n = 0
    f = R / 'assets/data/wordsets/fil_cliff_words.json'
    d = json.loads(f.read_text(encoding='utf-8'))
    for w in d['words']: w['rd'] = line(w['w'])
    f.write_text(json.dumps(d, ensure_ascii=False, indent=0), encoding='utf-8'); print('낱말', len(d['words']))
    for f in sorted(glob.glob(str(R / 'assets/data/dialogues/R*/*/*.json'))):
        if Path(f).name.startswith('tv_'): continue   # 필수 회화의 독음은 손으로 다듬은 것 — 덮지 않는다
        d = json.loads(Path(f).read_text(encoding='utf-8'))
        for t in d['turns']: t['rd'] = line(t['th']); n += 1
        Path(f).write_text(json.dumps(d, ensure_ascii=False, indent=1) + '\n', encoding='utf-8')
    print('회화 턴', n)


if __name__ == '__main__':
    if sys.argv[1:] == ['--fill']: fill()
    else:
        for a in sys.argv[1:]: print(line(a))
