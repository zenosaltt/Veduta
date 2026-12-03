#!/bin/bash
# SessionStart hook: prints a three-line summary of the current work context.
# Its stdout is added to Claude's context at the start of each session.
# It must never block a session, so it always exits 0.

cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null

branch=$(git branch --show-current 2>/dev/null)
[ -z "$branch" ] && branch="unknown"

commit=$(git log -1 --oneline 2>/dev/null)
[ -z "$commit" ] && commit="none"

# Oldest open issue first; '.[]' prints nothing when the list is empty.
if ! issue=$(gh issue list --state open --search "sort:created-asc" --limit 1 \
    --json number,title --jq '.[] | "#\(.number) \(.title)"' 2>/dev/null) \
   || [ -z "$issue" ]; then
  issue="none"
fi

echo "Branch: $branch"
echo "Last commit: $commit"
echo "Open issue: $issue"

exit 0
