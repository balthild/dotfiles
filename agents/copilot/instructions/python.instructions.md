---
name: Python
description: Guidelines for using Python.
applyTo: "**"

# Gemini
trigger: always_on
---

Never install packages globally with `pip`.

- To use Python libraries in a script, create a virtual environment with `uv`.
- To run a CLI tool from PyPI, run it via `uvx` / `uv tool` without installing, or install it in an isolated environment with `pipx`.
