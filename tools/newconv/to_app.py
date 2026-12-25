#!/usr/bin/env python3
"""새 회화 확정본(data/newconv/review/l*.txt) → 앱 편 파일 assets/data/dialogues/R<1~3>/<주제>/<id>.json.

  python3 tools/newconv/to_app.py          # 태국어앱에서 온 편(R0~R4)을 지우고 필리핀어 150편을 쓴다 + pubspec 의 회화 폴더 줄을 맞춘다

· 단계: l1 → R1(8턴, kind short) · l2 → R2 · l3 → R3. 주제 폴더: L3 는 id 의 도메인(tr 여행 · lf 생활 · lv 연애 · fr 친구 · wk 일),
  L1·L2 는 제목·장면의 낱말로 고른다(DOM_KEYS, 안 걸리면 life).
· 무료 = L1 앞 절반, L2·L3 는 주제마다 앞 한 편(합쳐 다섯 편씩 — NOTICES 12-03).
· 턴 칸 이름 th 는 태국어앱 코드가 읽는 자리라 그대로 둔다(내용은 필리핀어). rd(한글 독음)·lemmas 는 비워 둔다(독음 규칙·낱말 목록이 생긴 뒤).
· 통째 표현(+ 줄)은 그 표현이 처음 나오는 턴의 note 에 「필리핀어 = 뜻 · 언제 쓰는지」로 싣는다. 꼴이 바뀐 것은 NOTE_AT 에 턴을 적는다(못 찾으면 멈춤).
· 글쓴이 표시(written_by)는 싣지 않는다(공개 저장소).
"""
import json, os, re, shutil, glob, sys
R = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
OUT = f'{R}/assets/data/dialogues'
sys.path.insert(0, f'{R}/tools')
import newconv_prompt as n

L3DOM = {'tr': 'travel', 'lf': 'life', 'lv': 'love', 'fr': 'friends', 'wk': 'work'}
DOM_KEYS = [
    ('travel', '택시 그랩 지프니 트라이시클 버스 공항 호텔 게스트하우스 숙소 여행 관광 길을 길 표 기차 터미널 국경 환전 비자 성당 지도 배 체크인 마닐라 베이'),
    ('work', '회사 사무실 동료 팀장 회의 출근 퇴근 학교 수업 선생 교실 시험 숙제 면접 일'),
    ('love', '데이트 고백 좋아하 소개팅 남자친구 여자친구 연인 사귀'),
    ('friends', '친구 모임 파티 생일 노래 축제 놀'),
]
EMOJI = {'travel': '🛺', 'work': '💼', 'love': '💕', 'friends': '🤝', 'life': '🏠'}
EMOJI_EP = {'l3_fr_15': '🕯️', 'l3_fr_13': '👶', 'l3_fr_08': '⭐', 'l3_fr_12': '🌧️'}  # 장례·세례·새벽 미사·물난리는 친구 묶음 그림이 안 맞는다
REGION = {'l1': 'R1', 'l2': 'R2', 'l3': 'R3'}


def domain(e):
    m = re.match(r'l3_([a-z]+)_', e['id'])
    if m: return L3DOM[m.group(1)]
    text = e['title'] + ' ' + e['scene']
    for d, keys in DOM_KEYS:
        if any(k in text for k in keys.split()): return d
    return 'life'


def toks(x):
    """견줄 낱말만 — 대소문자·문장부호·줄임표(…)·높임말 po 와 따옴표 꼴(’yan = 'yan)은 가리지 않는다."""
    x = re.sub(r'\([^)]*\)', ' ', x.lower()).replace('’', '').replace("'", '').replace('‘', '')
    return [w for w in re.findall(r'[a-zñáéíóú0-9{}]+', x) if w != 'po']


def find_turn(turns, lo):
    """통째 표현이 나오는 턴 → (턴, 맞은 비율). 낱말이 차례대로 가장 많이 나오는 턴, 같으면 바싹 붙어 나오는 턴, 그다음 앞선 턴."""
    want, best = toks(lo), (0, 0, None)
    for t in turns:
        have = toks(t['th'])
        for st in range(len(have)):
            j, hit, last = st, 0, st
            for w in want:
                k = next((k for k in range(j, len(have)) if have[k] == w), None)
                if k is not None: hit += 1; last = k; j = k + 1
            key = (hit / max(1, len(want)), -(last - st))
            if hit and (best[2] is None or key > best[:2]): best = (*key, t)
    return best[2], best[0]


# 대사에서 꼴이 바뀌어 낱말로는 못 찾는 표현 — (편, 표현) → 턴 번호. None = 대사에 없어 싣지 않는다
NOTE_AT = {('l3_tr_09', 'May hinahabol po kasi ako.'): 3, ('l3_fr_13', 'Unang beses mo ba?'): 2}


def place_notes(eid, turns, chunks):
    """통째 표현 메모를 그 표현이 나오는 턴에 단다. 못 찾으면 멈춘다(엉뚱한 줄에 달지 않는다)."""
    for t in turns: t['note'] = ''
    for lo, ko, use in (c[:3] for c in chunks):
        if (eid, lo) in NOTE_AT:
            hit = next((t for t in turns if t['num'] == NOTE_AT[eid, lo]), None)
            if hit is None: continue
        else:
            hit, r = find_turn(turns, lo)
            if r < 1: raise SystemExit(f'{eid}: 「{lo}」 가 대사에 없다({r:.2f}) — NOTE_AT 에 턴을 적는다')
        hit['note'] += ('\n' if hit['note'] else '') + f'{lo} = {ko} · {use}'


def main():
    for d in glob.glob(f'{OUT}/R[0-4]'): shutil.rmtree(d)
    total, per = 0, {}
    for lv in ('l1', 'l2', 'l3'):
        eps = n.episodes(f'{R}/data/newconv/review/{lv}.txt')
        seen_dom = {}
        for k, e in enumerate(eps):
            dom = domain(e)
            seen_dom[dom] = seen_dom.get(dom, 0) + 1
            free = k < len(eps) // 2 if lv == 'l1' else seen_dom[dom] == 1
            turns = [{'num': i, 'speaker': t[0], 'th': t[1], 'rd': '', 'ko': t[2], 'note': '', 'tags': [], 'new': [], 'lemmas': []}
                     for i, t in enumerate(e['turns'], 1)]
            place_notes(e['id'], turns, e['chunks'])
            j = {'id': e['id'], 'region': REGION[lv], 'island': dom, 'kind': 'short' if lv == 'l1' else 'long', 'purpose': [dom], 'domain': [dom],
                 'title': e['title'], 'emoji': EMOJI_EP.get(e['id'], EMOJI[dom]), 'scene': e['scene'], 'where': '', 'speakers': {'A': '{name}', 'B': e['b']},
                 'register': 'casual', 'twist': 0, 'flags': [], 'goal': '', 'expressions': [c[0] for c in e['chunks']], 'free': free, 'turns': turns}
            p = f'{OUT}/{REGION[lv]}/{dom}/{e["id"]}.json'
            os.makedirs(os.path.dirname(p), exist_ok=True)
            json.dump(j, open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
            total += 1; per[(REGION[lv], dom)] = per.get((REGION[lv], dom), 0) + 1
    # 커리큘럼 기본값 — 단계 = 회화 단계(R1·R2·R3), 편 순서 = 확정본 순서. 서버 판(rev 가 더 높으면)이 이긴다.
    desc = {'l1': '인사·가게·길 묻기 — 짧은 대화 8턴', 'l2': '약속·부탁·사정 말하기 — 12턴', 'l3': '여행·생활·연애·친구·일 — 긴 대화 14턴'}
    plan = {'lang': 'fil', 'rev': 1, 'prep': 0, 'freeSteps': 2, 'freeSenseLevels': 5,
            'stages': [{'n': k, 'title': f'{k}단계', 'desc': desc[lv], 'pick': [3, 5, 10], 'pass': 80, 'daily': {'light': 1, 'normal': 2, 'focus': 3}, 'free': k == 1,
                        'dialogueIds': [e['id'] for e in n.episodes(f'{R}/data/newconv/review/{lv}.txt')]}
                       for k, lv in enumerate(('l1', 'l2', 'l3'), 1)]}
    json.dump(plan, open(f'{R}/assets/curriculum_fil.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    # pubspec 의 회화 폴더 줄을 지금 있는 폴더로
    pp = f'{R}/pubspec.yaml'
    lines = open(pp, encoding='utf-8').read().split('\n')
    pat = re.compile(r'^(\s*)- assets/data/dialogues/R[0-4]/[^/]+/$')
    idx = [i for i, l in enumerate(lines) if pat.match(l)]
    ind = pat.match(lines[idx[0]]).group(1)
    new = [f'{ind}- assets/data/dialogues/{r}/{d}/' for r, d in sorted(per)]
    lines[idx[0]:idx[-1] + 1] = new
    open(pp, 'w', encoding='utf-8').write('\n'.join(lines))
    print(total, '편 ·', ' '.join(f'{r}/{d} {c}' for (r, d), c in sorted(per.items())))


if __name__ == '__main__':
    main()
