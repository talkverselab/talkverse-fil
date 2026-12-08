#!/usr/bin/env python3
"""필리핀어(타갈로그어) 절벽구간 산출 — 라오어·우즈베크어앱과 같은 방식(누적 55·60·70·80% 에 처음 닿는 순위 = 구간 끝).

  python3 tools/cliff/cliff_fil.py <말뭉치 폴더> <출력 폴더>

- 말뭉치: 폴더 안 spoken_*.txt.gz(자막·강연·예문 = 구어) · web_*.txt.gz(웹 문장)를 읽는다. 공개 저장소라 제공처 이름은 적지 않는다.
- 줄 고르기: 필리핀어 기능어(ang·ng·sa·mga·ay·hindi …)가 둘 이상 있고, 영어 기능어(the·and·of …)가 그보다 적은 줄만 쓴다.
  웹 자료에는 영어·다른 언어 줄이 많이 섞여 있다. 영어 낱말이 섞인 필리핀어 줄(Taglish)은 그대로 둔다 — 실제 말투다.
  같은 줄이 되풀이되면 한 번만 센다(메뉴·광고 되풀이).
- 낱말: 소문자로 맞추고 글자(ñ 포함)·붙임표·줄임 부호(') 로 된 덩어리. 'yung·'yan 같은 줄임 꼴은 부호를 떼지 않는다(구어 꼴 그대로 센다).
  접사 붙은 꼴(kumain·kinain·kakain)은 따로 센다 — 기본형 묶기는 다음 단계(사람 검토와 함께).
- 섞는 법: plain(그냥 합침) · balanced(구어와 웹을 토큰 수로 반반) · spoken · web. 기준은 balanced(구어 자료가 넉넉하다).
출력: fil_top2500_<mix>.csv(rank,token,freq,cum_pct) · fil_cliff_summary.json
"""
import csv, gzip, json, re, sys
from collections import Counter
from pathlib import Path

TOK = re.compile(r"[a-zñ]+(?:['’-][a-zñ]+)*|'[a-zñ]+", re.I)
FIL = set('ang ng sa mga ay hindi ito na ako ka siya ko mo niya natin namin kami tayo sila nila kayo ninyo po naman lang ba pa rin din yung iyong kung para dahil pero kasi ni si nang may wala oo yan iyan dito diyan doon ano sino saan bakit paano kailan'.split())
ENG = set('the and of to is in that it for you was with on are this be at have not but they his from by or as he she we an will would there their what were been has had which do if all one can your'.split())
TARGETS = (55, 60, 70, 80)


def tokens(line):
    return [t.lower().replace('’', "'") for t in TOK.findall(line)]


def keep(toks):
    f = sum(t in FIL for t in toks)
    e = sum(t in ENG for t in toks)
    return f >= 2 and e < f


def load(src, kind):
    seen, out = set(), []
    for p in sorted(Path(src).glob(f'{kind}_*.txt.gz')):
        n = 0
        try:
            with gzip.open(p, 'rt', encoding='utf-8', errors='ignore') as fh:
                for l in fh:
                    l = l.strip()
                    if not l or l in seen:
                        continue
                    seen.add(l)
                    t = tokens(l)
                    if keep(t):
                        out.append(t); n += 1
        except EOFError:
            print(f'! {p.name}: 파일이 끊겨 있음 — 읽은 데까지만 씀', file=sys.stderr)
        print(f'{p.name}: {n} 줄', file=sys.stderr)
    return out


def cliff(c):
    total = sum(c.values())
    rows, s, ends, ti = [], 0, [], 0
    for r, (t, f) in enumerate(sorted(c.items(), key=lambda x: -x[1]), 1):
        s += f
        p = s / total * 100
        rows.append((r, t, f, round(p, 2)))
        while ti < len(TARGETS) and p >= TARGETS[ti]:
            ends.append(r); ti += 1
    cov = {n: rows[n - 1][3] for n in (500, 1000, 1500, 2000, 2500) if len(rows) >= n}
    return rows, ends, cov, total


def main(src, out):
    out = Path(out); out.mkdir(parents=True, exist_ok=True)
    cnt, nlines = {}, {}
    for kind in ('spoken', 'web'):
        lines = load(src, kind)
        nlines[kind] = len(lines)
        c = Counter()
        for t in lines:
            c.update(t)
        cnt[kind] = c
    ns, nw = sum(cnt['spoken'].values()), sum(cnt['web'].values())
    mixes = {'plain': cnt['spoken'] + cnt['web'], 'spoken': cnt['spoken'], 'web': cnt['web']}
    wgt = nw / ns if ns else 1
    bal = Counter({t: f * wgt for t, f in cnt['spoken'].items()}); bal.update(cnt['web'])
    mixes['balanced'] = bal
    summary = {'lines': nlines, 'tokens': {'spoken': ns, 'web': nw}, 'balanced_spoken_weight': round(wgt, 2), 'mixes': {}}
    for name, c in mixes.items():
        rows, ends, cov, total = cliff(c)
        if not total:
            continue
        summary['mixes'][name] = {'ends': ends, 'coverage_at': cov, 'types': len(rows)}
        with open(out / f'fil_top2500_{name}.csv', 'w', newline='', encoding='utf-8') as fh:
            w = csv.writer(fh); w.writerow(['rank', 'token', 'freq', 'cum_pct'])
            for r, t, f, p in rows[:2500]:
                w.writerow([r, t, round(f, 1), p])
    json.dump(summary, open(out / 'fil_cliff_summary.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print(json.dumps(summary, ensure_ascii=False, indent=1))


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
