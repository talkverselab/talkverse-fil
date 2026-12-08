#!/usr/bin/env python3
"""문법 밑글(data/grammar/lessons.txt) → assets/data/grammar/lessons.json. 독음(roman)은 tools/rd_fil.py 규칙.

  python3 tools/grammar/to_app.py
밑글 형식: `@id|이모지|제목|부제|머리말` / `#꼴|이름|설명` / `필리핀어|한국어 뜻`. 칸 이름(th·roman·nameKo)은 화면이 읽는 그대로.
"""
import json, sys
from pathlib import Path
R = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(R / 'tools'))
import rd_fil
lessons = []
for l in (R / 'data/grammar/lessons.txt').read_text(encoding='utf-8').splitlines():
    if not l or l.startswith('# '): continue
    if l.startswith('@'):
        i, e, t, s, intro = l[1:].split('|'); lessons.append({'id': i, 'emoji': e, 'title': t, 'sub': s, 'intro': intro, 'items': []})
    elif l.startswith('#'):
        f, n, d = l[1:].split('|'); lessons[-1]['items'].append({'form': f, 'roman': '', 'nameKo': n, 'desc': d, 'examples': []})
    else:
        f, ko = l.split('|'); lessons[-1]['items'][-1]['examples'].append({'th': f, 'roman': rd_fil.line(f), 'ko': ko})
out = {'meta': {'title': '초급 문법 코스', 'note': f'필리핀어 기초 문법 {len(lessons)}과. 예문은 전부 자체 제작. 독음은 한글(규칙).', 'src': 'data/grammar/lessons.txt'}, 'lessons': lessons}
(R / 'assets/data/grammar/lessons.json').write_text(json.dumps(out, ensure_ascii=False, indent=1) + '\n', encoding='utf-8')
print(len(lessons), '과 ·', sum(len(x['items']) for x in lessons), '항목 ·', sum(len(i['examples']) for x in lessons for i in x['items']), '예문')
