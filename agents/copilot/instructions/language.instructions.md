---
name: Language
description: Guidelines for output language.
applyTo: "**"

# Gemini
trigger: always_on
---

Use any language you want for internal thinking, but always reply to the user in Simplified Chinese (explanations, summaries, answers). Keep code, identifiers, file paths, terminal commands, and error messages in their original form.

Write code comments and docs in English by default, with these exceptions:

- If at least 60% of existing comments in the codebase are in Chinese, write new comments in Chinese to stay consistent with the rest of the codebase.
- If at least 60% of existing docs in the codebase are in Chinese, write new docs in Chinese to stay consistent with the rest of the codebase.
- For localized docs, use that locale's language.
- If the user asks for a specific language, use it.
