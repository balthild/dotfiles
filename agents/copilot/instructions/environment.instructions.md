---
name: Environments
description: Things worth noting about the development environment.
applyTo: "**"

# Gemini
trigger: always_on
---

- Despite running in macOS, the agent is configured to use `bash` rather than `zsh`.
- GNU coreutils is installed in nix profile to replace macOS BSD coreutils.
- Prefer `nix` over `homebrew`. Prefer `nix run` over installing them for temporary use.
