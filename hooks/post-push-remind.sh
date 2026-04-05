#!/usr/bin/env bash
# interdeploy: PostToolUse hook for Bash
# Detects git push and reminds to monitor the Vercel deploy.

TOOL_INPUT="${CLAUDE_TOOL_INPUT:-}"

# Only trigger on git push commands
if ! echo "$TOOL_INPUT" | grep -qE '\bgit\s+push\b'; then
  exit 0
fi

# Check if this repo has Vercel integration (look for vercel.json or .vercel)
REPO_ROOT=$(git rev-parse --show-toplevel 2>/dev/null) || exit 0
if [[ ! -f "$REPO_ROOT/vercel.json" && ! -d "$REPO_ROOT/.vercel" && ! -f "$REPO_ROOT/apps/web/vercel.json" ]]; then
  exit 0
fi

SHA=$(git rev-parse --short HEAD 2>/dev/null) || exit 0
BRANCH=$(git branch --show-current 2>/dev/null) || BRANCH="unknown"

echo "Pushed ${SHA} on ${BRANCH}. Vercel deploy starting."
echo "Run /deploy-watch to monitor and auto-fix any build failures."
