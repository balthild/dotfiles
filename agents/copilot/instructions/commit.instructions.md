---
name: Commit
description: Guidelines for writing commit messages.
applyTo: "**"

# Gemini
trigger: always_on
---

Inspect the existing commit messages before creating a new commit. When writing commit messages, if the project has existing commit messages, follow the existing style. Otherwise, use the style described below.

## Commit Style for New Projects

- Use Conventional Commits.
- Lowercase the first word after the prefix (e.g., `feat: support something`), unless it is a proper noun (e.g., GitHub, OAuth).
- Keep messages as short as possible with a concise, high-level summary of the change.
- Write a single-line message with no commit body.
