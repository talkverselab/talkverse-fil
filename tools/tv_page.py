#!/usr/bin/env python3
"""필리핀어 필수 회화 한 장 — 저장소의 tv_[0-9]*.json + why.json 으로 index.html 을 만든다."""
import json, sys, glob, os, html

repo, why_path, out = sys.argv[1], sys.argv[2], sys.argv[3]
why = json.load(open(why_path))
eps = []
for p in sorted(glob.glob(os.path.join(repo, 'data/newdlg/TV/tv_[0-9]*.json'))):
    d = json.load(open(p))
    w = why.get(d['id'], {})
    eps.append({
        'id': d['id'], 'emoji': d.get('emoji', ''), 'title': d['title'],
        'topic': w.get('topic', ''), 'why': w.get('why', ''), 'isNew': w.get('new', False),
        'scene': d.get('scene', ''), 'goal': d.get('goal', ''),
        'speakers': d['speakers'],
        'turns': [{'s': t['speaker'], 'th': t['th'], 'rd': t['rd'], 'ko': t['ko']} for t in d['turns']],
    })

e = html.escape
NAME = '나'

def name(s):
    return s.replace('{name}', NAME)

slides = []
for i, ep in enumerate(eps):
    num = int(ep['id'].split('_')[1])
    short = ep['title'].split('·', 1)[-1].strip()
    rows = []
    for t in ep['turns']:
        who = ep['speakers'].get(t['s'], t['s'])
        me = t['s'] == 'A'
        rows.append(
            f'<li class="turn {"me" if me else "them"} sp-{e(t["s"])}">'
            f'<span class="who">{e(name(who))}</span>'
            f'<div class="bubble"><p class="th" lang="fil">{e(t["th"])}</p>'
            f'<p class="rd">{e(t["rd"])}</p><p class="ko">{e(name(t["ko"]))}</p></div></li>')
    slides.append(f'''<section class="ep" id="ep-{num:02d}" aria-label="{num}편 {e(short)}">
<div class="ep-inner">
<header class="ep-head">
<p class="eyebrow"><span class="num">{num:02d}</span><span class="topic">{e(ep["topic"])}</span>{'<span class="tag">새로 쓴 편</span>' if ep['isNew'] else ''}</p>
<h2><span class="emoji" aria-hidden="true">{e(ep["emoji"])}</span>{e(short)}</h2>
<dl class="meta">
<div><dt>고른 까닭</dt><dd>{e(ep["why"])}</dd></div>
<div><dt>장면</dt><dd>{e(name(ep["scene"]))}</dd></div>
<div><dt>배우는 것</dt><dd>{e(ep["goal"])}</dd></div>
</dl>
</header>
<ol class="chat">
{chr(10).join(rows)}
</ol>
</div>
</section>''')

nav = ''.join(
    f'<a href="#ep-{int(ep["id"].split("_")[1]):02d}" data-i="{i}">{int(ep["id"].split("_")[1])}</a>'
    for i, ep in enumerate(eps))

page = f'''<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>필리핀어 필수 회화</title>
<meta name="claude:search" content="필리핀어(타갈로그어) 필수 회화 {len(eps)}편을 한 화면에 한 편씩 넘겨 보는 원고 모음. 편마다 주제와 고른 까닭, 장면이 머리에 있고 대사는 채팅 말풍선으로 필리핀어 원문·한글 발음·한국어 뜻을 보여 준다. 숫자·시간·요일·돈 같은 기초와 필리핀어 학습자가 걸리는 문법 주제를 다룬다.">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Gowun+Dodum&family=IBM+Plex+Sans+KR:wght@400;500;600&family=Bricolage+Grotesque:opsz,wght@12..96,500;12..96,700&display=swap" rel="stylesheet">
<style>
:root {{
  /* 배치: 가로로 넘기는 장(한 화면 한 편). 위에 편 번호 띠, 장 안은 머리(주제·까닭) + 채팅. */
  --paper: #f3f6f4;
  --card: #ffffff;
  --ink: #17262b;
  --muted: #5d6f73;
  --line: #d5dedb;
  --sea: #0f6e7a;      /* 주인공 말풍선 */
  --sea-ink: #ffffff;
  --mango: #f2b632;    /* 강조 */
  --them: #e6eeeb;     /* 상대 말풍선 */
  --display: "Bricolage Grotesque", "IBM Plex Sans KR", system-ui, sans-serif;
  --body: "IBM Plex Sans KR", "Apple SD Gothic Neo", "Malgun Gothic", system-ui, sans-serif;
  --soft: "Gowun Dodum", "IBM Plex Sans KR", system-ui, sans-serif;
}}
@media (prefers-color-scheme: dark) {{
  :root:not([data-theme="light"]) {{
    --paper: #0f191c; --card: #16252a; --ink: #e8f0ee; --muted: #9bb0b2; --line: #2a3d42;
    --sea: #2a9aa6; --sea-ink: #06171a; --mango: #f2b632; --them: #20343a;
    color-scheme: dark;
  }}
}}
:root[data-theme="dark"] {{
  --paper: #0f191c; --card: #16252a; --ink: #e8f0ee; --muted: #9bb0b2; --line: #2a3d42;
  --sea: #2a9aa6; --sea-ink: #06171a; --mango: #f2b632; --them: #20343a;
  color-scheme: dark;
}}
* {{ box-sizing: border-box; }}
html, body {{ height: 100%; margin: 0; }}
body {{ background: var(--paper); color: var(--ink); font-family: var(--body); font-size: 16px; line-height: 1.55;
  display: flex; flex-direction: column; }}
.top {{ display: flex; align-items: center; gap: 12px; padding: 10px 16px; border-bottom: 1px solid var(--line);
  background: var(--card); flex-wrap: wrap; }}
.top h1 {{ font-family: var(--display); font-size: 1.05rem; font-weight: 700; margin: 0; letter-spacing: -0.01em; }}
.top .count {{ color: var(--muted); font-size: 0.85rem; }}
.nav {{ display: flex; gap: 4px; margin-left: auto; flex-wrap: wrap; }}
.nav a {{ font-family: var(--display); font-variant-numeric: tabular-nums; width: 30px; height: 30px; display: grid;
  place-items: center; border-radius: 50%; color: var(--muted); text-decoration: none; font-size: 0.9rem;
  border: 1px solid var(--line); }}
.nav a[aria-current="true"] {{ background: var(--ink); color: var(--paper); border-color: var(--ink); }}
.nav a:focus-visible, button:focus-visible {{ outline: 2px solid var(--mango); outline-offset: 2px; }}
.deck {{ flex: 1; min-height: 0; min-width: 0; display: flex; overflow-x: auto; overflow-y: hidden;
  scroll-snap-type: x mandatory; scrollbar-width: none; }}
.deck::-webkit-scrollbar {{ display: none; }}
.ep {{ flex: 0 0 100%; min-width: 0; scroll-snap-align: start; overflow-y: auto; padding: 20px 16px 88px; }}
.ep-inner {{ max-width: 680px; margin: 0 auto; display: flex; flex-direction: column; gap: 20px; }}
.eyebrow {{ display: flex; align-items: center; gap: 10px; margin: 0 0 6px; font-size: 0.85rem; color: var(--muted); }}
.eyebrow .num {{ font-family: var(--display); font-weight: 700; font-size: 1.6rem; color: var(--sea); line-height: 1; }}
.eyebrow .topic {{ font-weight: 600; color: var(--ink); }}
.eyebrow .tag {{ background: var(--mango); color: #2b1d00; border-radius: 4px; padding: 1px 7px; font-size: 0.75rem; font-weight: 600; }}
.ep-head h2 {{ font-family: var(--soft); font-size: 1.7rem; line-height: 1.25; margin: 0 0 12px; font-weight: 400; text-wrap: balance; }}
.ep-head .emoji {{ margin-right: 8px; }}
.meta {{ margin: 0; display: grid; gap: 6px; border-left: 3px solid var(--mango); padding-left: 12px; }}
.meta div {{ display: grid; grid-template-columns: 5.2em 1fr; gap: 8px; font-size: 0.92rem; }}
.meta dt {{ color: var(--muted); }}
.meta dd {{ margin: 0; }}
.chat {{ list-style: none; margin: 0; padding: 0; display: flex; flex-direction: column; gap: 12px; }}
.turn {{ display: flex; flex-direction: column; gap: 3px; max-width: 86%; align-items: flex-start; }}
.turn.me {{ align-self: flex-end; align-items: flex-end; }}
.who {{ font-size: 0.78rem; color: var(--muted); padding: 0 4px; }}
.bubble {{ background: var(--them); border-radius: 16px 16px 16px 4px; padding: 10px 14px; }}
.turn.me .bubble {{ background: var(--sea); color: var(--sea-ink); border-radius: 16px 16px 4px 16px; }}
.turn.sp-C .bubble, .turn.sp-D .bubble {{ background: var(--card); border: 1px solid var(--line); }}
.bubble p {{ margin: 0; }}
.th {{ font-weight: 600; font-size: 1.05rem; }}
.rd {{ font-size: 0.82rem; opacity: 0.72; }}
.ko {{ font-size: 0.93rem; margin-top: 4px !important; padding-top: 4px; border-top: 1px solid color-mix(in srgb, currentColor 18%, transparent); }}
.pager {{ position: fixed; left: 0; right: 0; bottom: 0; display: flex; justify-content: center; gap: 10px; padding: 12px 16px;
  background: linear-gradient(to top, var(--paper) 60%, transparent); pointer-events: none; }}
.pager button {{ pointer-events: auto; font: inherit; font-weight: 500; border: 1px solid var(--line); background: var(--card);
  color: var(--ink); border-radius: 999px; padding: 8px 18px; cursor: pointer; }}
.pager button:disabled {{ opacity: 0.4; cursor: default; }}
@media (max-width: 420px) {{
  .top h1 {{ width: 100%; }} .nav {{ margin-left: 0; }}
  .ep-head h2 {{ font-size: 1.4rem; }} .turn {{ max-width: 94%; }}
}}
@media (prefers-reduced-motion: no-preference) {{ .deck {{ scroll-behavior: smooth; }} }}
</style>
</head>
<body>
<header class="top">
<h1>필리핀어 필수 회화</h1>
<span class="count">{len(eps)}편 · 주인공 {NAME}(학습자)</span>
<nav class="nav" aria-label="편 고르기">{nav}</nav>
</header>
<main class="deck" id="deck" tabindex="0">
{chr(10).join(slides)}
</main>
<div class="pager">
<button type="button" id="prev">이전 편</button>
<button type="button" id="next">다음 편</button>
</div>
<script>
const deck = document.getElementById('deck');
const eps = [...deck.querySelectorAll('.ep')];
const links = [...document.querySelectorAll('.nav a')];
const prev = document.getElementById('prev'), next = document.getElementById('next');
let cur = 0;
function go(i) {{
  i = Math.max(0, Math.min(eps.length - 1, i));
  deck.scrollTo({{ left: eps[i].offsetLeft - deck.offsetLeft }});
}}
function mark() {{
  cur = Math.round(deck.scrollLeft / deck.clientWidth);
  links.forEach((a, i) => a.setAttribute('aria-current', i === cur ? 'true' : 'false'));
  prev.disabled = cur === 0; next.disabled = cur === eps.length - 1;
}}
deck.addEventListener('scroll', mark, {{ passive: true }});
prev.addEventListener('click', () => go(cur - 1));
next.addEventListener('click', () => go(cur + 1));
links.forEach((a, i) => a.addEventListener('click', ev => {{ ev.preventDefault(); go(i); history.replaceState(null, '', a.hash); }}));
addEventListener('keydown', ev => {{
  if (ev.key === 'ArrowRight') go(cur + 1);
  if (ev.key === 'ArrowLeft') go(cur - 1);
}});
function fromHash() {{
  const i = eps.findIndex(s => '#' + s.id === location.hash);
  if (i >= 0) {{ const b = deck.style.scrollBehavior; deck.style.scrollBehavior = 'auto'; go(i); deck.style.scrollBehavior = b; }}
  mark();
}}
addEventListener('hashchange', fromHash);
fromHash();
</script>
</body>
</html>
'''
open(out, 'w').write(page)
print(out, len(eps), 'eps', len(page), 'bytes')
