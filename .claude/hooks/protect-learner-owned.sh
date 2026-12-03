#!/bin/bash
# LEARNER-OWNED
# Blocks Claude from editing files marked LEARNER-OWNED in their first two lines.
file=$(jq -r '.tool_input.file_path // empty')

if [ -n "$file" ] && [ -f "$file" ] && head -n 2 "$file" | grep -q 'LEARNER-OWNED'; then
  echo "$file is LEARNER-OWNED: suggest the change in chat and let Zeno type it." >&2
  exit 2
fi
exit 0
