#!/usr/bin/env python3
"""낱말 뜻(data/cliff/fil_lemma_ko.tsv) → 앱 절벽 단어 자료 assets/data/wordsets/fil_cliff_words.json.

  python3 tools/cliff/to_app.py

넣는 것: 비고가 비었거나 「뜻갈림」인 줄. 뺀 것: 외래(영어 철자 그대로)·고유·불확실.
구간 끝 = 구어 빈도 순위 80·127·348·1,238·2,500(R1~R5 → 화면 이름 L0·L0·L1·L2·L3). 한글 독음(rd)은 아직 없다 — 빈 값.
메뉴는 뜻 검수가 끝난 뒤 lib/core/fil_ready.dart 에 'cliff' 를 더해 연다.
"""
import json, pathlib
R = pathlib.Path(__file__).resolve().parents[2]
ends = [80, 127, 348, 1238, 2500]
def tier(k): return next(f'R{i}' for i, e in enumerate(ends, 1) if k <= e)
words, skipped = [], 0
for line in open(R / 'data/cliff/fil_lemma_ko.tsv', encoding='utf-8').read().splitlines():
    rank, w, pos, ko, note = (line.split('\t') + [''] * 5)[:5]
    if note not in ('', '뜻갈림') or not ko.strip(): skipped += 1; continue
    words.append({'r': int(rank), 'w': w, 'rd': '', 'ko': ko.strip(), 'g': tier(int(rank))})
json.dump({'_meta': '절벽 단어 화면용 · tools/cliff/to_app.py', 'ends': ends, 'words': words, 'conv': []},
          open(R / 'assets/data/wordsets/fil_cliff_words.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
print(len(words), '낱말 · 뺀 줄', skipped, '· 구간 끝', ends)
