---
name: chiudi
description: Draft the PR and the next issue at the end of a session, then offer to push and open the PR.
disable-model-invocation: true
allowed-tools: Bash(git:*), Bash(gh:*)
---

## Current state
- Branch: !`git branch --show-current`
- Branch commits: !`git log --oneline main..HEAD`
- Changed files: !`git diff --stat main...HEAD`
- Uncommitted changes: !`git status --short`
- Open issues: !`gh issue list --state open --limit 5`
- Open milestones: !`gh api 'repos/{owner}/{repo}/milestones?state=open&per_page=20' --jq 'sort_by(.number) | .[] | "\(.title): \(.open_issues) open, \(.closed_issues) closed"'`

## Task
If the branch is `main`, stop and say so in Italian: work must be on a branch.

1. Suggest a PR title and description in English: what changes, how to try
   it out, new glossary terms, and a final `Closes #<n>` line for the issue
   this branch works on.
2. Suggest the next issue: a title, the milestone it belongs to (the first
   open milestone above that still has work left), and a description
   starting with "Next step". Use the milestones as roadmap hints.
3. Ask in Italian: "Faccio push e apro la PR?" Then stop and wait.
4. Only after a clear yes, and only if there are no uncommitted changes:
   - `git push -u origin <branch>`
   - `gh pr create --base main --title "<title>" --body-file -` with the
     agreed description on stdin
   - `gh pr checks --watch` (if it says no checks are reported yet, wait
     15 seconds and try once more), then report the result in Italian.

Never merge, never create issues, never change files. The merge stays
Zeno's click on GitHub ("Create a merge commit").
