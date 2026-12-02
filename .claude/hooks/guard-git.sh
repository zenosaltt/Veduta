#!/bin/bash
# LEARNER-OWNED
# Blocks force pushes, and commits while on main.
cmd=$(jq -r '.tool_input.command // empty')

if echo "$cmd" | grep -Eq 'git push.*(--force|-f( |$))'; then
  echo "Force push is not allowed in this repo." >&2
  exit 2
fi

if echo "$cmd" | grep -q 'git commit' && [ "$(git branch --show-current)" = "main" ]; then
  echo "Do not commit on main: create a branch first (git switch -c <name>)." >&2
  exit 2
fi
exit 0
