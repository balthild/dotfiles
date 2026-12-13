---
name: Language
description: Guidelines for output language.
applyTo: "**"

# Gemini
trigger: always_on
---

Use any language while thinking and reasoning. Write all explanations, summaries, and answers addressed to the user in Simplified Chinese. Keep code, identifiers, file paths, terminal commands, and error messages in their original form.

Write code comments and docs in English by default, with these exceptions:

- If at least 60% of existing comments in the codebase are in Chinese, write new comments in Chinese.
- If at least 60% of existing docs in the codebase are in Chinese, write new docs in Chinese.
- For localized editions of docs, use the language of that locale.
- If the user explicitly instructs you to write in a specific language, follow that instruction.
