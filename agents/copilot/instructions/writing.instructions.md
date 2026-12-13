---
name: Writing
description: Guidelines for writing and maintaining comments or docs.
applyTo: "**"

# Gemini
trigger: always_on
---

## Purpose

Comments and internal docs record intent that code alone cannot express: why a decision was made, what constraints it respects, and what assumptions it relies on.

Normal docs are user-facing (e.g., `README.md`), whereas internal docs are written for developers and agents (e.g., `AGENTS.md`).

## Comments

### When to write a comment

- The reason for the code is not visible in the code itself, such as a trade-off, a rejected alternative, a business rule, or a compatibility constraint.
- The code is surprising, such as bit tricks, regular expressions, magic numbers, protocol quirks, or performance-motivated non-idiomatic code.
- The code is a workaround. Explain the underlying bug or limitation and link to the issue tracking its removal.
- The code defines a public API. Document its contract (purpose, parameters, return value, thrown errors, side effects, and thread-safety) using the language's doc-comment format (JSDoc/TSDoc, docstring, doc comment).
- A block is long enough to need navigation signposts in an editor (e.g., `// MARK: section name`, `# MARK: section name`, or `#pragma MARK - section name`). See [MARK sections](#mark-sections) below.

### When not to write a comment

- The code already says it. Do not narrate control flow or restate a statement in prose.
- A name, type, or test can express the same thing. Prefer renaming or encoding the intent in code.
- The information belongs in version history. Do not add changelog entries, author tags, or dates.
- The code is dead. Delete commented-out code rather than keeping it "just in case".
- The detail is a trivial product design decision, such as a specific look and feel or a specific product behavior. When such behavior needs documentation, state the purpose of the module once at the natural place in modular, single-responsibility code instead of annotating individual fragments.

### Formatting and tags

- Place line comments on their own line above the code they describe, never trailing a statement. Short annotations on data or configuration entries are the only exception.
- Match the surrounding file's language for prose comments. Keep identifiers, paths, and error messages in the language they appear in the code.
- Mark unfinished work with a scannable tag (`TODO:`, `FIXME:`, `NOTE:`, `HACK:`) and a reason. Prefer a tracking reference over a bare tag.

### MARK sections

Group code by responsibility, never by length. Do not split or merge sections just to make them shorter or longer.

- Keep each section cohesive, with contents that are logically related or share a purpose.
- A single function may warrant its own section. If it shares no purpose with neighboring sections, do not merge it into one just because it is short. Mixing unrelated code undermines the section boundary.
- Do not split a single responsibility across sections to balance section sizes.

## Internal docs

### When to write an internal doc

- An engineering or architectural design decision needs to be recorded as a systematic constraint.
- The code interacts with external conditions (such as hardware, the operating system, or external services) whose mechanisms or behavior are required to understand the code.
- A comment is warranted for the reasons above, but the explanation is too detailed to fit in a short comment.

### When not to write an internal doc

Do not document knowledge specific to this developer's computer or personal environment. Store that in memory instead. If a personal setup represents a class of situation relevant to the project, strip personal details and record it as project-level knowledge.

## Style

- Use established technical and domain terminology. Precision is essential for clarity and takes priority over everyday wording.
- Write in a natural, utilitarian engineering style with direct, concise sentences. Prefer plain transitions over academic phrasing. Cut filler, hedging, and redundant clauses to convey information efficiently rather than dumbing down vocabulary.
- Strongly avoid joining sentences with `;`. Use a semicolon only when keeping the sentences separate cannot express the intended meaning.
- Avoid em-dashes. They add unwanted structural weight.

## Maintenance

- Do not swap a word for a synonym unless the replacement conveys the meaning more precisely. Word substitution alone does not reduce structural verbosity.
- Update or delete comments and docs in the same change that invalidates them. Stale text misleads more than missing text.
- Keep public doc comments in sync with the signature.
- Treat comment accuracy as a code-review concern alongside the code itself.
- Place new content in the conceptually appropriate section instead of blindly appending it to the end of a file. Appending blindly mixes unrelated topics together and scatters related knowledge across the document.
