---
name: spec_next
description: >-
  Name the next spec gate and ask before continuing.
disable-model-invocation: true
---

# Spec next

Thin entry for **next**. Does not own stage behaviour.

1. Read the shared skill at [`../spec/SKILL.md`](../spec/SKILL.md).
2. Run **Stage detection** (Infer › next). Do not open a stage file until the author confirms (unless session auto-continue is already armed under shared rules).
3. Resolve folder / slug from chat context or an `@` path the same way `/spec` does.

Do not copy `stages/`, `templates/`, or validate scripts into this peer folder. Do not redefine gates, Progress, or validate rules.
