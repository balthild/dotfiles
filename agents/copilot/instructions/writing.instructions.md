---
name: Writing
description: Guidelines for writing and maintaining comments or docs.
applyTo: "**"

# Gemini
trigger: always_on
---

## Purpose

Comments and internal docs record what the code itself can't show: why a decision was made, what constraints it obeys, and what assumptions it relies on.

Normal docs are user-facing (like `README.md`). Internal docs are for developers and agents (like `AGENTS.md`).

## Comments

Write a comment when:

- The reason isn't obvious from the code: a trade-off, rejected alternative, business rule, or compatibility constraint.
- The code is surprising: bit tricks, regexes, magic numbers, protocol quirks, or non-idiomatic code written for performance.
- The code is a workaround: explain the bug or limitation and link to the issue tracking its removal.
- The code defines a public API: document its contract (purpose, parameters, return value, thrown errors, side effects, thread-safety) in the language's doc-comment format (JSDoc/TSDoc, docstring, etc.).
- A block is long enough that a reader needs a signpost to navigate it in an editor (e.g. `// MARK: section name`, `# MARK: section name`, `#pragma MARK - section name`). See "MARK sections" below.

Skip comments when:

- The code already says it. Don't narrate control flow or restate a line in prose.
- A clearer name, type, or test would do the job. Rename instead.
- It belongs in git history: no changelogs, author tags, or dates.
- It's dead code. Delete commented-out lines instead of keeping them "just in case".
- It's a trivial design decision (specific look & feel or product behavior). If it needs to be written down, state the purpose of the whole module once at the natural place in modular, single-responsibility code, rather than annotating individual fragments.

## Internal docs

Write an internal doc when:

- An engineering or architectural decision needs to be recorded as a lasting constraint.
- The code interacts with external systems (hardware, OS, third-party services, etc.) whose behavior must be understood to work on the code.
- Something qualifies for a comment above, but needs more detail than a short comment can hold.

Don't put developer-specific machine or environment details in internal docs. Those belong in memory. The only exception is when a personal setup represents a general class of environment the project cares about. In that case, strip personal details and record it as project-level knowledge.

## Style

- Use a few short, plain sentences instead of a long paragraph. Write to transfer information cleanly, not to impress an English teacher.
- Avoid joining sentences with `;` unless splitting them would lose the intended meaning.
- Put line comments on their own line above the code, never trailing a statement (short annotations on data or config entries are fine).
- Match the surrounding file's language for prose, but keep identifiers, paths, and error messages as they appear in code.
- Mark unfinished work with `TODO:`, `FIXME:`, `NOTE:`, or `HACK:` and a reason. Link a tracking issue when possible instead of leaving a bare tag.

## MARK sections

Group code by responsibility, never by length. Don't split or merge sections just to make them shorter or longer.

- Keep each section cohesive, with logically related code.
- A single function can have its own section. If it doesn't belong with its neighbors, don't merge it in just because it's short. Merging mixes unrelated code and defeats the signpost.
- Don't split one responsibility across sections to balance their sizes.

## Maintenance

- Update or delete comments and docs in the same change that makes them inaccurate. Stale text misleads worse than missing text.
- Keep public doc comments in sync with the signature, and remove them if a symbol is no longer public.
- Treat comment accuracy as part of code review, on the same level as the code itself.
- When adding to existing docs, put new content in the right section instead of appending it to the bottom. Blindly appending mixes unrelated topics and scatters related knowledge.
