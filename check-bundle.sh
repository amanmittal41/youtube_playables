#!/usr/bin/env bash
# Pre-upload check against YouTube Playables bundle rules.
# Usage: bash check-bundle.sh <game-folder>      e.g.  bash check-bundle.sh clear-the-way
# Limits (Playables certification docs): each file < 30 MiB (recommended < 512 KiB),
# initial bundle < 30 MiB (recommended < 15 MiB), total < 250 MiB, at most 8000 files,
# file names only A-Z a-z 0-9 _ - . , relative paths only, no external URLs except YouTube/Google.
set -u
dir="${1:?give a game folder}"
fail=0
ok()   { printf '  \033[32mPASS\033[0m %s\n' "$1"; }
warn() { printf '  \033[33mWARN\033[0m %s\n' "$1"; }
bad()  { printf '  \033[31mFAIL\033[0m %s\n' "$1"; fail=1; }

MiB=1048576
files=$(find "$dir" -type f ! -name '*.md' ! -name '.*')
count=$(printf '%s\n' "$files" | grep -c .)
total=0; biggest=0; bigname=""
while IFS= read -r f; do
  s=$(wc -c <"$f"); total=$((total + s))
  [ "$s" -gt "$biggest" ] && biggest=$s && bigname=$f
  [ "$s" -ge $((30 * MiB)) ] && bad "file over 30 MiB: $f"
  [ "$s" -ge 524288 ] && [ "$s" -lt $((30 * MiB)) ] && warn "file over recommended 512 KiB: $f ($s bytes)"
  n=${f##*/}; [[ "$n" =~ ^[A-Za-z0-9._-]+$ ]] || bad "bad file name: $f"
done <<< "$files"

echo "== $dir"
echo "  files: $count   total: $total bytes ($((total / 1024)) KiB)   largest: $bigname ($biggest bytes)"
[ "$count" -le 8000 ] && ok "file count $count <= 8000" || bad "file count $count > 8000"
[ "$total" -lt $((15 * MiB)) ] && ok "whole game under 15 MiB (so the initial bundle is too)" || \
  { [ "$total" -lt $((250 * MiB)) ] && warn "over 15 MiB: check what loads before gameReady (must be < 30 MiB)" || bad "total over 250 MiB"; }
[ -f "$dir/index.html" ] && ok "index.html present" || bad "no index.html"

html=$(find "$dir" -type f \( -name '*.html' -o -name '*.js' -o -name '*.css' \))
ext=$(grep -ohE "https?://[a-zA-Z0-9.-]+[^\"' )<>]*" $html | grep -vE '^https?://(www\.)?youtube\.com/game_api/' | sort -u)
[ -z "$ext" ] && ok "no external URLs besides the Playables SDK" || bad "external URLs: $(echo $ext)"
grep -qE '<script src="https://www.youtube.com/game_api/v1"' "$dir/index.html" && ok "Playables SDK script tag present" || bad "Playables SDK script tag missing"
grep -qE '(src|href)="/' $html && bad "absolute paths found (use relative)" || ok "no absolute paths"
for api in firstFrameReady gameReady onPause onResume isAudioEnabled onAudioEnabledChange loadData saveData getLanguage; do
  grep -q "$api" "$dir/index.html" && ok "uses $api" || warn "does not use $api"
done
grep -qE 'navigator\.languages?\b' $html && bad "uses navigator.language (forbidden)" || ok "no navigator.language"
grep -qE '\beval\(|new Worker|WebAssembly' $html && warn "eval/Worker/WebAssembly may be declined in review" || ok "no eval/Worker/WebAssembly"
exit $fail
