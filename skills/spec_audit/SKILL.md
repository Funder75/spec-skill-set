---
name: spec_audit
description: >-
  Read-only audit or review of a spec folder.
disable-model-invocation: true
---

# Spec audit

Thin entry for audit / review spec. Does not own stage behaviour.

1. Read the shared skill at [`../spec/SKILL.md`](../spec/SKILL.md).
2. Run Infer / Stage detection for **audit / review spec** → [`../spec/stages/audit.md`](../spec/stages/audit.md).
3. Resolve folder / slug from chat context or an `@` path the same way `/spec` does.

Do not copy `stages/`, `templates/`, or validate scripts into this peer folder. Do not redefine gates, Progress, or validate rules.
