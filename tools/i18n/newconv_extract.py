#!/usr/bin/env python3
"""새 회화 확정본(data/newconv/review/l*.txt)의 한국어(제목·장면·대사 뜻·통째 표현 뜻·쓰임) → data/i18n/content_src/newconv_<단계>.json.

  python3 tools/i18n/newconv_extract.py

항목 = {"ko": 한국어, "tl": 같은 줄의 필리핀어(있으면)}. 같은 한국어는 한 번만. 조각·검사는 tools/i18n/newconv_work.py.
"""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
rows, seen = [], set()


def add(ko, tl=''):
    ko = ko.strip()
    if ko and ko not in seen:
        seen.add(ko); rows.append({'ko': ko, 'tl': tl} if tl else {'ko': ko})


for lv in ('l1', 'l2', 'l3'):
    src = ROOT / f'data/newconv/review/{lv}.txt'
    if not src.exists(): continue
    n0 = len(rows)
    for line in src.read_text(encoding='utf-8').split('\n'):
        if not line or line.startswith('#'): continue
        p = line.split('|')
        if p[0].startswith('@'):
            add(p[2]); add(p[3])
        elif p[0] == '+':
            add(p[2], p[1]); add(p[3])
        elif p[0] in 'AB':
            add(p[2], p[1])
    part = rows[n0:]   # 단계마다 따로(앞 단계에 이미 나온 한국어는 뺀다) — 검수가 끝난 단계부터 번역에 넘긴다
    (ROOT / f'data/i18n/content_src/newconv_{lv}.json').write_text(json.dumps(part, ensure_ascii=False, indent=0) + '\n', encoding='utf-8')
    print(lv, len(part), '항목 ·', sum(len(r['ko']) for r in part), '글자')
