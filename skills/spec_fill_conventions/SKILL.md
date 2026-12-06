---
name: spec_fill_conventions
description: >-
  Fill or update Project conventions in a spec_docs README.
disable-model-invocation: true
---

# Spec fill conventions

Thin entry for fill conventions. Does not own stage behaviour.

1. Read the shared skill at [`../spec/SKILL.md`](../spec/SKILL.md).
2. Run Infer / Stage detection for **fill conventions** → [`../spec/stages/fill-conventions.md`](../spec/stages/fill-conventions.md).
3. Resolve tree / folder context from chat or an `@` path the same way `/spec` does.

Do not copy `stages/`, `templates/`, or validate scripts into this peer folder. Do not redefine gates, Progress, or validate rules.
