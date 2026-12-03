---
name: riprendi
description: Summarize where Veduta work stands and where to restart.
disable-model-invocation: true
allowed-tools: Bash(git:*), Bash(gh:*)
---

## Current state
- Branch: !`git branch --show-current`
- Recent commits: !`git log --oneline -5`
- Uncommitted changes: !`git status --short`
- Open issues: !`gh issue list --state open --limit 3`

## Task
Using the state above (read an issue with `gh issue view <n>` if needed),
write at most five lines in Italian: what the open issue is about, the last
change, anything uncommitted, and a final line starting with "Riparti da:"
with the next concrete step (from the issue's "Next step" line if present).
Do not change any file.
