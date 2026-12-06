---
name: spec_create_epic
description: >-
  Create an epic overview (suggested specs and tasks).
disable-model-invocation: true
---

# Spec create epic

Thin entry for `create epic`. Does not own stage behaviour.

1. Read the shared skill at [`../spec/SKILL.md`](../spec/SKILL.md).
2. Run Infer / Stage detection for **`create epic`** → [`../spec/stages/create-spec.md`](../spec/stages/create-spec.md) › Write branch by Kind.
3. Resolve folder / slug from chat context or an `@` path the same way `/spec` does.

Do not copy `stages/`, `templates/`, or validate scripts into this peer folder. Do not redefine gates, Progress, or validate rules.
