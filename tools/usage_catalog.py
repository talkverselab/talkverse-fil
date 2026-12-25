#!/usr/bin/env python3
"""화면 열람 기록의 화면 목록을 tool/usage_catalog.json 으로 내보낸다(~/talkverse/_shared/talkverse_usage/USAGE_LOG.md §앱 5).
  python3 tools/usage_catalog.py [빌드 번호]
화면 ID 와 tier 는 앱과 같은 기준이어야 한다 — lib/services/usage.dart(ID) · lib/data/entitlement.dart(잠금).
  회화: 편 id. 무료 = 편 파일의 free 표시(tools/free_mark.py, 2026-12-03).
  언어감각: sense/<회 id>. 무료 = 보이는 급 가운데 앞 freeSenseLevels(curriculum_fil.json, 없으면 5) 급.
  문법: grammar/<과 id>. 무료 = 앞 freeSteps(없으면 2) 과.
내용이 늘거나 잠금 범위가 바뀌면 다시 내보내고 uk 세션에 알린다(올리기는 uk)."""
import glob, json, os, re, sys
R = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
A = f'{R}/assets'
J = lambda p: json.load(open(f'{A}/{p}', encoding='utf-8'))
pages = []
add = lambda page, tier, title: pages.append({'page': page, 'tier': tier, 'title': title or ''})

for p in sorted(glob.glob(f'{A}/data/dialogues/R*/*/*.json')):
    e = json.load(open(p, encoding='utf-8'))
    add(e['id'], 'free' if e.get('free') is True else 'pro', e.get('title_ko') or e.get('title') or e['id'])

cur = J('curriculum_fil.json')
levels = [l for l in J('data/grammar/sense_course.json')['levels'] if l.get('lessons')]
for i, lv in enumerate(levels):
    for ls in lv['lessons']:
        if ls.get('open') == 'loanword': continue      # 참고(다른 화면을 여는 칸)는 회차 화면이 아니다
        add(f"sense/{ls['id']}", 'free' if i < cur.get('freeSenseLevels', 5) else 'pro', f"{lv['id']} {ls.get('title', '')}".strip())

g = J('data/grammar/lessons.json'); g = g if isinstance(g, list) else g['lessons']
for i, ls in enumerate([x for x in g if x.get('items')], 1):  # 항목 없는 과는 화면에서도 숨긴다
    add(f"grammar/{ls['id']}", 'free' if i <= cur.get('freeSteps', 2) else 'pro', ls.get('title', ''))

ok = re.compile(r'^[\w./:#-]{1,120}$', re.A)
bad = [p['page'] for p in pages if not ok.match(p['page'])]
assert not bad, bad
assert len({p['page'] for p in pages}) == len(pages), '겹치는 화면 ID'
out = {'pages': pages}
if len(sys.argv) > 1:
    out = {'build': int(sys.argv[1]), **out}
os.makedirs(f'{R}/tool', exist_ok=True)
json.dump(out, open(f'{R}/tool/usage_catalog.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('화면', len(pages), {t: sum(p['tier'] == t for p in pages) for t in ('free', 'pro', 'exam')})
