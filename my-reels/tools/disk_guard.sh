#!/usr/bin/env bash
# Stops any render when free disk space is under 5 GB. A full disk can crash the machine mid-render.
# Runs before every shell command (see .claude/settings.json) and only acts on render commands.
MIN_GB=5
cmd=$(python3 -c 'import json,sys; print(json.load(sys.stdin).get("tool_input",{}).get("command",""))' 2>/dev/null)
if printf '%s' "$cmd" | grep -Eq '(^|[^[:alnum:]_])(ffmpeg|hyperframes|remotion)([^[:alnum:]_]|$)|\.claude/skills/[a-z]+/scripts/'; then
  dir="${CLAUDE_PROJECT_DIR:-.}"
  free_gb=$(df -Pk "$dir" | awk 'NR==2 {printf "%d", $4/1024/1024}')
  if [ "${free_gb:-0}" -lt "$MIN_GB" ]; then
    echo "Render stopped: only ${free_gb} GB free, and the limit is ${MIN_GB} GB. Free up space first." >&2
    exit 2
  fi
fi
exit 0
