#!/usr/bin/env bash
# PreToolUse hook (Bash): hard stop for git push.
# Refuses force pushes, mirror pushes and branch deletes, and any push that
# would reach the base branch (main or master). Exit 2 blocks the call.
input=$(cat)
cmd=$(printf '%s' "$input" | jq -r '.tool_input.command // empty')

case "$cmd" in
  *"git push"*) ;;
  *) exit 0 ;;
esac

if printf '%s' "$cmd" | grep -Eq -- '(^|[[:space:]])(--force|--force-with-lease|--force-if-includes|--mirror|--delete)([=[:space:]]|$)|(^|[[:space:]])-[a-zA-Z]*f[a-zA-Z]*([[:space:]]|$)|(^|[[:space:]])\+'; then
  echo "Blocked: force push, mirror push or branch delete. Only the repo owner can ask for that." >&2
  exit 2
fi

if printf '%s' "$cmd" | grep -Eq -- '(^|[[:space:]:])(main|master)([[:space:]]|$)'; then
  echo "Blocked: this push names the base branch. Pushes to main happen only when the owner asks." >&2
  exit 2
fi

branch=$(git branch --show-current 2>/dev/null)
if [ -z "$branch" ] || [ "$branch" = main ] || [ "$branch" = master ]; then
  echo "Blocked: this push would reach the base branch (current branch: ${branch:-detached}). Switch to a feature branch first." >&2
  exit 2
fi

exit 0
