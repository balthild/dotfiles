---
name: Commit
description: Guidelines for writing commit messages.
applyTo: "**"

# Gemini
trigger: always_on
---

Check the git log before committing. If the repo already has commits, match their style. Otherwise, follow these rules:

- Use Conventional Commits.
- Lowercase the first word after the prefix (e.g. `feat: support something`), unless it's a proper noun (e.g. GitHub, OAuth).
- Keep the message as short as possible: a concise, high-level summary of the change.
- Single line only. No commit body.
