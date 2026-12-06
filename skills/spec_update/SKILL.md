---
name: spec_update
description: >-
  Apply pending schema hops to active spec folders.
disable-model-invocation: true
---

# Spec update

Thin entry for `/spec update`. Does not own stage behaviour.

1. Read the shared skill at [`../spec/SKILL.md`](../spec/SKILL.md).
2. Run Infer / Stage detection for **`/spec update`** → [`../spec/stages/update.md`](../spec/stages/update.md).
3. Resolve folder / slug from chat context or an `@` path the same way `/spec` does.

Do not copy `stages/`, `templates/`, or validate scripts into this peer folder. Do not redefine gates, Progress, or validate rules.
