#!/bin/sh
f="${1:-$(dirname "$0")/../Forsaken OST (Roblox).txt}"
tmp="$f.tmp"
cr="$(printf '\r')"
n=0
: > "$tmp"

while IFS= read -r line || [ -n "$line" ]; do
  line_cr=""
  case "$line" in
    *"$cr") line_cr="$cr"; line="${line%"$cr"}" ;;
  esac
  case "$line" in
    *"|"*|""|\#*) ;;
    *http*)
      u="$(printf '%s' "$line" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
      if printf '%s\n' "$u" | grep -Eq '^https?://(www\.|m\.|music\.)?(youtube\.com/(watch\?[^[:space:]]*v=|shorts/|live/)|youtu\.be/)[^[:space:]|]+$'; then
        if out="$(yt-dlp --no-playlist --no-warnings -q --encoding utf-8 --print id --print title -- "$u")"; then
          id="$(printf '%s\n' "$out" | sed -n '1p')"
          title="$(printf '%s\n' "$out" | sed -n '2p')"
        else
          id=""
          title=""
        fi
        if [ -n "$id" ] && [ -n "$title" ]; then
          line="https://youtu.be/$id | $title"
          printf '%s\n' "$line"
          n=$((n + 1))
        else
          printf 'Skipped: %s\n' "$u" >&2
        fi
      fi
      ;;
  esac
  printf '%s%s\n' "$line" "$line_cr" >> "$tmp"
done < "$f"

if [ "$n" -gt 0 ]; then
  mv "$tmp" "$f"
else
  rm -f "$tmp"
fi
printf 'Formatted %d link(s).\n' "$n"
