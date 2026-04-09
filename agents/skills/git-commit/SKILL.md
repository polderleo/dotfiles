---
name: git-commit
description: A brief description of what this skill does
---

# git-commit

Instructions for the agent to follow when this skill is activated.

## When to use

Describe when this skill should be used.

## Instructions

1. First step
2. Second step
3. Additional steps as needed
---
name: git-commit
description: Handle git commits in this repository. Use when Codex needs to inspect git status or diffs, decide what to stage, draft or revise a commit message, review commit readiness, or run `git commit` while following this project's commit message convention.
---

# Git Commit

## Overview

Use this skill for anything related to git commits in this repository.

This skill is the rule set for how agents should prepare and make commits here: inspect the relevant Git changes, understand the actual behavior change, stage the intended files, and produce or use a commit message that matches the repository's convention instead of generic commit styles.

## Workflow

1. Inspect repository state first.
   Run `git status --short` to see whether the relevant changes are staged, unstaged, or both.
2. Read the diff that matches the user's intent.
   If changes are staged, inspect `git diff --cached --stat` and `git diff --cached`.
   If nothing is staged, inspect `git diff --stat` and `git diff`.
   If both staged and unstaged changes exist, be explicit about which set the message describes.
   If unrelated staged changes are present, unstage them or call them out before committing.
3. Infer the actual intent.
   Focus on user-visible behavior, bug fixes, cleanup, or refactors. Do not build the message from filenames alone.
4. Match local style.
   Use this repository's scope convention (see **Format** below).
5. Draft the message.
   Keep the subject concise, specific, and imperative.
   Prefer a single strong subject line unless the user asks for options.
   Add a body only when the change needs extra context, tradeoffs, or migration notes.
6. Commit correctly when asked.
   Confirm the intended changes are staged, or stage exactly the files the user asked for.
   Do not include unrelated changes just because they are already in the worktree.
   Then run `git commit` with the final message produced from this convention.

## Format

We use a scope prefix followed by an imperative summary. This convention is the default rule agents should follow for commits in this project.

```
<scope>[,<scope>...]: <imperative summary>
```

- **Scope**: Primary area(s) touched by the change. Use lowercase scopes taken from directory names or cross-cutting labels such as `app`, `prompts`, `convex`, `docs`, `.github`, `root`, or `all`.
- **Multiple scopes**: When a change spans multiple areas, list scopes separated by commas, for example `prompts, app: ...`.
- **Summary**: Keep the commit message in the imperative mood and sentence case, for example `app: adjust title claim on login page`.

## Subject Line Rules

- Use the `<scope>: <summary>` format above.
- Keep the summary focused on the primary change.
- Avoid vague subjects like `update files`, `misc fixes`, or `WIP`.
- Avoid trailing periods.
- Avoid stuffing implementation details into the subject when a short body would be clearer.
- Prefer scopes that already exist in the repo (`app`, `convex`, `prompts`, `docs`, `.github`, `root`).

## Output Patterns

When the user asks for a commit message, return:

- One best subject line by default.
- One sentence of rationale only if helpful.

When the user asks for options, return 3 candidates that differ by emphasis:

- Behavior-focused
- Refactor/implementation-focused
- Broader cross-cutting summary

When the user asks you to commit, provide the final message first, then run `git commit` only after confirming the relevant changes are staged or after staging exactly what the user requested.

When the user asks anything about how to commit in this repo, use this skill's convention as the source of truth unless newer repository documentation overrides it.

## Heuristics

- If one change dominates, optimize the subject for that change and leave secondary edits for the body or omit them.
- If the diff is mostly cleanup, say `clean up`, `remove unused`, or `refactor` instead of overstating behavior changes.
- If the change fixes a bug, name the bug or symptom.
- If the diff mixes unrelated concerns, call that out instead of forcing a misleading single message.
- If there is not enough context from the diff, say so and ask for the missing scope rather than guessing.

## Examples

- `app: improve recorder start and resume feedback`
- `convex: persist export format selection`
- `root, app: remove elevenlabs integration`
- `app, convex: support source language detection in transcription flow`

Use these as style references, not fixed templates.
