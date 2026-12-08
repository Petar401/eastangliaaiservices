#!/usr/bin/env bash
# PreToolUse hook: refuse edits to files that silently break the live site if changed.
#   CNAME                                -> GitHub Pages custom domain
#   <32 hex chars>.txt at the repo root  -> IndexNow ownership keys (Bing verification)
#   .github/workflows/indexnow.yml       -> IndexNow submission
# Exit 2 blocks the tool call and shows the message to Claude.
input=$(cat)
path=$(printf '%s' "$input" | python3 -c 'import json,sys; d=json.load(sys.stdin); print((d.get("tool_input") or {}).get("file_path",""))' 2>/dev/null)
[ -z "$path" ] && exit 0
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
rel="${path#"$root"/}"
if [[ "$rel" == "CNAME" || "$rel" == ".github/workflows/indexnow.yml" || "$rel" =~ ^[0-9a-f]{32}\.txt$ ]]; then
  echo "Blocked: $rel is protected (custom domain / IndexNow). Ask the user to change it by hand if this is really intended." >&2
  exit 2
fi
exit 0
