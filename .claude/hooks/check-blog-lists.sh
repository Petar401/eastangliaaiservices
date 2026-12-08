#!/usr/bin/env bash
# Stop hook: if blog posts or the lists that index them changed, make sure they are still in sync
# (sitemap.xml, blog/index.html, llms.txt, llms-full.txt) before Claude finishes.
input=$(cat)
# Don't loop: if Claude is already continuing because of this hook, let it stop.
printf '%s' "$input" | grep -q '"stop_hook_active": *true' && exit 0
cd "${CLAUDE_PROJECT_DIR:-$(pwd)}" || exit 0
changed=$( { git diff --name-only HEAD; git ls-files --others --exclude-standard; } 2>/dev/null \
  | grep -E '^(blog/|sitemap\.xml$|llms\.txt$|llms-full\.txt$)' )
[ -z "$changed" ] && exit 0
if ! out=$(python3 scripts/check-blog-lists.py 2>&1); then
  echo "Blog post lists are out of sync — fix before finishing:" >&2
  echo "$out" | grep -E '::error::|missing|does not exist' >&2
  exit 2
fi
exit 0
