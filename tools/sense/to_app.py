#!/usr/bin/env python3
"""언어감각 밑글(data/sense/course.txt) → assets/data/grammar/sense_course.json. 독음(rd)은 tools/rd_fil.py 규칙.

  python3 tools/sense/to_app.py
밑글 형식: `@id|제목|머리말` / `S|말하는 이|필리핀어|한국어`({낱말|번호} = 색칠) / `F|각주` / `R|참고 제목` / `P|머리|풀이`.
"""
import json, re, sys
from pathlib import Path
R = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(R / 'tools'))
import rd_fil
MARK = re.compile(r'\{([^|}]*)\|\d+\}')
levels = []
for l in (R / 'data/sense/course.txt').read_text(encoding='utf-8').splitlines():
    if not l or l.startswith('# '): continue
    k, _, rest = l.partition('|')
    if k.startswith('@'):
        t, note = rest.split('|')
        levels.append({'id': k[1:], 'title': t, 'lessons': [
            {'id': f'{k[1:]}-talk', 'title': f'{t} — 외울 대화', 'kind': 'memorize', 'written_by': 'Claude 밑글 · Gemini 검수', 'video': '', 'note': note, 'sentences': [], 'footnotes': []},
            {'id': f'{k[1:]}-ref', 'kind': 'ref', 'title': '', 'points': []}]})
    elif k == 'S':
        who, body = rest.split('|', 1)
        cut = next(i for i, c in enumerate(body) if c == '|' and body[:i].count('{') == body[:i].count('}'))   # 색칠 표시 밖의 첫 |
        th, ko = body[:cut], body[cut + 1:]
        levels[-1]['lessons'][0]['sentences'].append({'who': who, 'th': th, 'rd': rd_fil.line(MARK.sub(r'\1', th)), 'ko': ko})
    elif k == 'F': levels[-1]['lessons'][0]['footnotes'].append(rest)
    elif k == 'R': levels[-1]['lessons'][1]['title'] = rest
    elif k == 'P':
        head, tip = rest.split('|'); levels[-1]['lessons'][1]['points'].append({'head': head, 'tip': tip, 'sentences': []})
out = {'title': '언어감각 익히기', 'subtitle': '대화 통째로 외우기 → 참고', 'levels': levels}
(R / 'assets/data/grammar/sense_course.json').write_text(json.dumps(out, ensure_ascii=False, indent=1) + '\n', encoding='utf-8')
print(len(levels), '급 · 문장', sum(len(x['lessons'][0]['sentences']) for x in levels), '· 참고', sum(len(x['lessons'][1]['points']) for x in levels))
