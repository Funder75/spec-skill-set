---
name: spec_create
description: >-
  Create or resume a feature or bugfix design folder.
disable-model-invocation: true
---

# Spec create

Thin entry for create (feature / bugfix). Does not own stage behaviour.

1. Read the shared skill at [`../spec/SKILL.md`](../spec/SKILL.md).
2. Run Infer / Stage detection for **create** (feature or bugfix) → [`../spec/stages/create-spec.md`](../spec/stages/create-spec.md). Match `create epic` and create-spec-for rows in the shared Infer table first when those verbs apply; this peer is ordinary create / resume.
3. Resolve folder / slug from chat context or an `@` path the same way `/spec` does.

Do not copy `stages/`, `templates/`, or validate scripts into this peer folder. Do not redefine gates, Progress, or validate rules.
