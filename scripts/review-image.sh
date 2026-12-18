#!/usr/bin/env bash
# Ask Codex to review one image for realism and AI mistakes.
# Runs read-only; Codex sees only the image and the checklist below.
#
# Usage: scripts/review-image.sh <image-file>
# Prints one JSON object: {"verdict","realism","issues","summary"}
set -euo pipefail

[ $# -eq 1 ] && [ -f "$1" ] || { sed -n '2,6p' "$0"; exit 1; }
command -v codex >/dev/null || { echo "codex CLI not found" >&2; exit 1; }

root=$(git rev-parse --show-toplevel)
img=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
reply=$(mktemp); errlog=$(mktemp)
trap 'rm -f "$reply" "$errlog"' EXIT

codex exec --ephemeral -s read-only -C "$root" \
  -i "$img" \
  --output-schema "$root/scripts/image-review.schema.json" \
  -o "$reply" \
  "You are a strict photo editor. The attached image was AI-generated for a local business website aimed at older adults and their families. Visitors must believe it is a real photograph. Look at it closely, zooming into details, and judge only this image; don't read or change any files.

Check for:
- hands and fingers (count, joints, how they grip objects), and faces, eyes, teeth and ears
- skin that looks waxy, too smooth or plastic, and hair that melts into the background
- objects that merge into each other, bend wrongly or float, and wrong perspective or shadows
- devices with wrong shapes, impossible buttons, or cables going nowhere
- any visible text, logos or brand marks, including garbled ones
- an overly glossy, too-perfect stock-photo or CGI look
- anything that would look odd or disrespectful to an older viewer

Use verdict 'regenerate' for any flaw a normal visitor could notice; otherwise 'pass'." </dev/null >/dev/null 2>"$errlog" || { echo "codex review failed:" >&2; tail -20 "$errlog" >&2; exit 1; }

cat "$reply"
