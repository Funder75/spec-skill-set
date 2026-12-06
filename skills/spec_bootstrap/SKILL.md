---
name: spec_bootstrap
description: >-
  Bootstrap a missing spec_docs tree README and archive.
disable-model-invocation: true
---

# Spec bootstrap

Thin entry for Bootstrap. Does not own stage behaviour.

1. Read the shared skill at [`../spec/SKILL.md`](../spec/SKILL.md).
2. Run **Bootstrap** for the chosen (or default) home tree — copy tree README template, archive keep, conventions Fixed-choice — via [`../spec/SKILL.md`](../spec/SKILL.md) › Bootstrap (and [`../spec/stages/create-spec.md`](../spec/stages/create-spec.md) › Bootstrap when that stage owns the write). Do not invent a second bootstrap doctrine.
3. Resolve home tree from chat context or an `@` path the same way `/spec` does.

When that tree’s `README.md` already exists → stop after saying the tree is already bootstrapped. Do not re-copy the README template over an existing file. For conventions only, point the author at `spec_fill_conventions` rather than duplicating fill-conventions here.

Do not copy `stages/`, `templates/`, or validate scripts into this peer folder. Do not redefine gates, Progress, or validate rules.
