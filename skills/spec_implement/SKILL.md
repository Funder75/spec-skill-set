---
name: spec_implement
description: >-
  Implement the next open phase (or continue).
disable-model-invocation: true
---

# Spec implement

Thin entry for implement / continue. Does not own stage behaviour.

1. Read the shared skill at [`../spec/SKILL.md`](../spec/SKILL.md).
2. Run Infer / Stage detection for **implement / continue** → [`../spec/stages/implement.md`](../spec/stages/implement.md).
3. Resolve folder / slug from chat context or an `@` path the same way `/spec` does.

Do not copy `stages/`, `templates/`, or validate scripts into this peer folder. Do not redefine gates, Progress, or validate rules.
