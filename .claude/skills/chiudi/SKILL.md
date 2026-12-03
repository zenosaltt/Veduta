---
name: chiudi
description: Draft the PR and the next issue at the end of a session.
disable-model-invocation: true
allowed-tools: Bash(git:*), Bash(gh:*)
---

## Current state
- Branch: !`git branch --show-current`
- Branch commits: !`git log --oneline main..HEAD`
- Changed files: !`git diff --stat main...HEAD`

## Task
Using the state above suggest a PR title and description (what changes, how
to try it out, new glossary terms). Plus, suggest a new issue with a title,
and a description starting with "Next step". Write suggested text in English.
Do not change any file. Do not create new PRs or issues.
