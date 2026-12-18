#!/usr/bin/env bash
# Generate a photo with ChatGPT's image model (GPT Image) through the Codex CLI.
# Use it only when no suitable licensed stock photo exists.
#
# Usage: scripts/generate-image.sh <name> "<scene>" [format]
#   name    lowercase-with-dashes; saved as public/images/<name>.png
#   scene   what the photo shows
#   format  default "landscape 3:2"; also "portrait 2:3" or "square 1:1"
#
# Every image is logged with its prompt in agents/website/notes/images.md.
set -euo pipefail

if [ $# -lt 2 ]; then
  sed -n '2,10p' "$0"
  exit 1
fi

name=$1
scene=$2
format=${3:-landscape 3:2}
root=$(git rev-parse --show-toplevel)
out="public/images/$name.png"
log="$root/agents/website/notes/images.md"

[[ $name =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] || { echo "name must be lowercase-with-dashes" >&2; exit 1; }
[ -e "$root/$out" ] && { echo "$out already exists; pick another name or delete it first" >&2; exit 1; }
command -v codex >/dev/null || { echo "codex CLI not found" >&2; exit 1; }

style="Photorealistic and documentary, like a real photo rather than glossy stock. Soft natural daylight, warm and calm colors, set in a Central Florida home. No brand logos, no words and no readable screen content; device buttons may show simple generic symbols (arrows, numbers, a power icon) so they look real. Any person shown is an anonymous model, never a specific real person."

mkdir -p "$root/public/images"
reply=$(mktemp); errlog=$(mktemp)
trap 'rm -f "$reply" "$errlog"' EXIT

codex exec --ephemeral -s workspace-write -C "$root" -o "$reply" \
  "Use your image generation tool to create ONE image and save it to $out. Do not create or change any other file.

Scene: $scene
Style: $style
Format: $format

Reply with only the file path." </dev/null >/dev/null 2>"$errlog" || { echo "codex failed:" >&2; tail -20 "$errlog" >&2; exit 1; }

[ -f "$root/$out" ] || { echo "Codex did not create $out. Its reply:" >&2; cat "$reply" >&2; exit 1; }

if [ ! -f "$log" ]; then
  printf '# Image log\n\nEvery image on the site, where it came from and its license. Generated images must never be presented as real clients or as the founders.\n' > "$log"
fi
printf '\n## %s\n- File: `%s`\n- Source: AI-generated with GPT Image via Codex CLI, %s\n- Scene: %s\n- Format: %s\n' \
  "$name" "$out" "$(date +%Y-%m-%d)" "$scene" "$format" >> "$log"

echo "$out"
