#!/bin/bash
# Gemini 검수 대기열: prompts/ 에 있고 raw/ 에 답이 없는 프롬프트를 한 건씩(간격 60초) 보낸다. BLOCKED·LOGOUT 이면 멈춘다.
# 쓰기: bash tools/gemini_queue.sh [무늬(기본 *)]   — 한 번에 한 개만 띄울 것
cd "$(dirname "$0")/.." || exit 1
P=${GQ_P:-data/newconv/gemini/prompts}; R=${GQ_R:-data/newconv/gemini/raw}; pat="${1:-*}"
curl -s -m 3 127.0.0.1:9273/json/version >/dev/null || ssh -fN -L 9273:127.0.0.1:9273 macmini4
while :; do
  n=0
  for f in $P/$pat.md; do
    b=$(basename "$f"); [ -s "$R/$b" ] && continue
    n=1; ok=0
    for try in 1 2 3; do
      out=$(GEMINI_TEXTCONTENT=${GEMINI_TEXTCONTENT:-0} GEMINI_RAW=1 GEMINI_AUTO=1 GEMINI_STABLE=${GEMINI_STABLE:-8} GEMINI_CDP_PORT=9273 /usr/bin/python3 tools/gemini_send.py "$f" "$R/$b" 2>&1 | tail -1)
      echo "$(date +%H:%M:%S) $b try$try $out"
      case "$out" in OK*) grep -q '검수 끝' "$R/$b" && { ok=1; break; } || { echo "  끊긴 답 — 다시"; rm -f "$R/$b"; };; BLOCKED*|LOGOUT*) echo STOP; exit 2;; esac
      sleep 60
    done
    [ $ok = 1 ] || { echo "FAIL $b"; exit 3; }
    sleep 60
  done
  [ $n = 0 ] && break
done
echo DONE
