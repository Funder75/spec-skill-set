---
name: spec_explore
description: >-
  Decide whether an ask needs a spec folder (read-only).
disable-model-invocation: true
---

# Spec explore

Thin entry for the explore stage. Does not own stage behaviour.

1. Read the shared skill at [`../spec/SKILL.md`](../spec/SKILL.md).
2. Run Infer / Stage detection for **explore** → [`../spec/stages/explore.md`](../spec/stages/explore.md).
3. Resolve folder / slug from chat context or an `@` path the same way `/spec` does.

Do not copy `stages/`, `templates/`, or validate scripts into this peer folder. Do not redefine gates, Progress, or validate rules.
