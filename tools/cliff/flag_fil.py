#!/usr/bin/env python3
"""빈도표에 표시를 붙인다 — 이름(대문자로 쓰인 몫이 큰 낱말)과 영어 낱말 후보. 지우지 않고 칸만 더한다(사람·검수가 확정).

  python3 tools/cliff/flag_fil.py <말뭉치 폴더> data/cliff/fil_top2500_spoken.csv data/cliff/fil_top2500_spoken_flag.csv
- cap: 줄 첫 낱말이 아닌 자리에서 대문자로 시작한 몫(0~1). 0.6 넘으면 name 후보.
- en: 영어만으로 된 줄(필리핀어 기능어 없음)에서의 빈도 ÷ 필리핀어 줄에서의 빈도 비가 크면 english 후보.
"""
import csv, gzip, sys
from collections import Counter
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
from cliff_fil import TOK, FIL, ENG

src, inp, outp = sys.argv[1:4]
words = {r['token'] for r in csv.DictReader(open(inp, encoding='utf-8'))}
cap, tot, en_c, fil_c = Counter(), Counter(), Counter(), Counter()
for p in sorted(Path(src).glob('spoken_*.txt.gz')) + sorted(Path(src).glob('web_wm.txt.gz')):
    with gzip.open(p, 'rt', encoding='utf-8', errors='ignore') as fh:
        for l in fh:
            raw = TOK.findall(l)
            low = [t.lower().replace('’', "'") for t in raw]
            f = sum(t in FIL for t in low); e = sum(t in ENG for t in low)
            is_fil = f >= 2 and e < f
            is_en = f == 0 and e >= 2
            for i, (r, t) in enumerate(zip(raw, low)):
                if t not in words:
                    continue
                if is_fil:
                    fil_c[t] += 1
                    if i:
                        tot[t] += 1
                        if r[0].isupper(): cap[t] += 1
                elif is_en:
                    en_c[t] += 1
rows = list(csv.DictReader(open(inp, encoding='utf-8')))
with open(outp, 'w', newline='', encoding='utf-8') as fh:
    w = csv.writer(fh); w.writerow(['rank', 'token', 'freq', 'cum_pct', 'cap', 'en_ratio', 'flag'])
    for r in rows:
        t = r['token']
        c = cap[t] / tot[t] if tot[t] else 0
        er = en_c[t] / (fil_c[t] + 1)
        flag = 'name' if c > 0.6 else ('english' if er > 0.5 else '')
        w.writerow([r['rank'], t, r['freq'], r['cum_pct'], round(c, 2), round(er, 2), flag])
