---
name: spec_linear_sync
description: >-
  Create or repair Linear tracker links for a folder.
disable-model-invocation: true
---

# Spec linear sync

Thin entry for linear sync. Does not own stage behaviour.

1. Read the shared skill at [`../spec/SKILL.md`](../spec/SKILL.md).
2. Run Infer / Stage detection for **linear sync** → [`../spec/stages/linear-sync.md`](../spec/stages/linear-sync.md).
3. Resolve folder / slug from chat context or an `@` path the same way `/spec` does.

Do not copy `stages/`, `templates/`, or validate scripts into this peer folder. Do not redefine gates, Progress, or validate rules.
