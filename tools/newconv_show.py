#!/usr/bin/env python3
"""Gemini 답(raw)의 지적마다 밑글 원문 줄을 함께 보인다: python3 tools/newconv_show.py <raw.md> <draft.txt>"""
import re, sys
raw, draft = sys.argv[1:3]
D = {}
for l in open(draft, encoding='utf-8').read().splitlines():
    if l.startswith('@'): ep = l.split('|')[0][1:]; D[ep] = {'t': [], 'c': []}
    elif l[:2] in ('A|', 'B|'): D[ep]['t'].append(l)
    elif l.startswith('+'): D[ep]['c'].append(l)
for l in open(raw, encoding='utf-8').read().splitlines()[2:]:
    l = l.strip()
    if not l or '고칠 것 없음' in l and '줄' not in l: continue
    m = re.search(r'(l\d_\w+_\d+)', l)
    if m and m.group(1) in D:
        n = re.search(r'줄 ?\[?(\d+)', l)
        e = D[m.group(1)]
        if n and 0 < int(n.group(1)) <= len(e['t']): print('  원:', e['t'][int(n.group(1)) - 1])
        elif '표현' in l: [print('  원:', c) for c in e['c']]
    print(l)
