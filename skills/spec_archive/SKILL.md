---
name: spec_archive
description: >-
  Archive a finished spec folder after confirmation.
disable-model-invocation: true
---

# Spec archive

Thin entry for archive. Does not own stage behaviour.

1. Read the shared skill at [`../spec/SKILL.md`](../spec/SKILL.md).
2. Run Infer / Stage detection for **archive** → [`../spec/stages/implement.md`](../spec/stages/implement.md) › Archive.
3. Resolve folder / slug from chat context or an `@` path the same way `/spec` does.

Do not copy `stages/`, `templates/`, or validate scripts into this peer folder. Do not redefine gates, Progress, or validate rules.
