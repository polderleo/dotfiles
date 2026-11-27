---
name: github-post
description: Post an issue, comment or review on GitHub as Leopold. Use before writing any issue, issue comment, PR comment, review reply or review body through gh or an API.
---

# GitHub posts

Posts go out from Leopold's account, so every one of them says a model wrote
it. Without the line, readers assume Leopold typed it himself.

```md
> [!NOTE]
> Written by [MODEL-ID] on behalf of Leopold

[actual post]
```

GitHub renders the alert with its own icon and label, so the line carries no
emoji of its own.

`MODEL-ID` is your own model identifier, no harness suffixes: `claude-opus-5.5`,
`claude-fable-5-2`, `gpt-6.2-sol`.

This covers issue bodies, issue comments, PR comments, replies to review
threads and review bodies. Anything a human reads as Leopold speaking needs the
line. Commit messages and PR descriptions carry their own attribution.

## Repo conventions

Before a new issue or a top-level comment, look at how the repo writes them:

- `.github/ISSUE_TEMPLATE/`, `.github/pull_request_template.md`,
  CONTRIBUTING.md and AGENTS.md. Fill a template when one fits.
- Recent issues and PRs: `gh issue list --state all --limit 15` and
  `gh pr list --state all --limit 15`. Match their title style, labels and
  structure.

Write in the language those titles and bodies use. When they're mostly German,
write the title, the post and the note line in German:

Replies to a review thread or comment use the thread's language instead, even
when the repo leans German.

## Content

An "I" in a post is Leopold. Only give judgments he stated or agreed to in
the conversation; ask him when the post needs one he hasn't given.

Say the thing and stop. A post earns its place by carrying a reason, a commit
SHA, a file reference or a screenshot. Acknowledging, agreeing or restating
what the diff already shows adds nothing. When you dismiss a finding, give the
reason that makes it wrong. When you changed something, say what and where.
