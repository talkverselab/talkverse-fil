#!/usr/bin/env python3
"""검수 반영: 밑글(draft/<밑글>.txt)의 <첫 편 id>~<끝 편 id> 에 바꿈 목록을 적용해 review/<단계>.txt 에 잇는다(이미 있는 편은 바꿔 넣음).
쓰기: python3 tools/newconv_apply.py l3_c l3_wk_01 l3_wk_04 바꿈.tsv l3
바꿈.tsv = 「옛 글<TAB>새 글」 한 줄씩 — 옛 글은 그 범위에 꼭 한 번 나와야 한다. 고친 줄은 review/<단계>_changes.txt 에 적힌다."""
import sys
from pathlib import Path
stem, first, last, tsv, lv = sys.argv[1:6]
L = Path(f'data/newconv/draft/{stem}.txt').read_text(encoding='utf-8').splitlines()
ids = [i for i, l in enumerate(L) if l.startswith('@')]
a = next(i for i in ids if L[i].startswith('@' + first + '|'))
bi = next(i for i in ids if L[i].startswith('@' + last + '|'))
b = next((i for i in ids if i > bi), len(L))
old = '\n'.join(L[a:b]); out = old
for ln in Path(tsv).read_text(encoding='utf-8').splitlines():
    if not ln.strip(): continue
    x, y = ln.split('\t')
    assert out.count(x) == 1, (x, out.count(x))
    out = out.replace(x, y)
new = out.splitlines()
assert len(new) == b - a
rp = Path(f'data/newconv/review/{lv}.txt')
R = rp.read_text(encoding='utf-8').splitlines() if rp.exists() else [f'# {lv.upper()} 확정본 — Claude 밑글(draft/)에 Gemini 검수(gemini/raw/)를 반영. 줄 형식은 l1.txt 와 같다.']
have = {l.split('|')[0] for l in R if l.startswith('@')}
assert not any(l.split('|')[0] in have for l in new if l.startswith('@')), '이미 반영된 편'
rp.write_text('\n'.join(R + new) + '\n', encoding='utf-8')
cp = Path(f'data/newconv/review/{lv}_changes.txt')
C = cp.read_text(encoding='utf-8').splitlines() if cp.exists() else ['# Gemini 검수를 반영해 고친 줄 — 고치기 전 → 고친 뒤']
ep = ''; n = 0
for o, w in zip(L[a:b], new):
    if o.startswith('@'): ep = o.split('|')[0][1:]
    if o != w: C.append(f'{ep}: {o} → {w}'); n += 1
cp.write_text('\n'.join(C) + '\n', encoding='utf-8')
allr = R + new
print(lv, sum(l.startswith('@') for l in allr), '편 · 이번에 고친 줄', n)
