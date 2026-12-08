#!/usr/bin/env bash
# PostToolUse hook: run the same html-validate check as CI on any HTML file Claude just edited.
# Exit 2 feeds the errors back to Claude so it fixes them straight away.
input=$(cat)
path=$(printf '%s' "$input" | python3 -c 'import json,sys; d=json.load(sys.stdin); print((d.get("tool_input") or {}).get("file_path",""))' 2>/dev/null)
[[ "$path" == *.html && -f "$path" ]] || exit 0
cd "${CLAUDE_PROJECT_DIR:-$(pwd)}" || exit 0
if ! out=$(npx --yes html-validate@9 "$path" 2>&1); then
  echo "html-validate found problems in $path (CI will fail on these):" >&2
  echo "$out" >&2
  exit 2
fi
exit 0
