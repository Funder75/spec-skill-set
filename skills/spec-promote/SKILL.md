---
name: spec-promote
description: >-
  Write the next document: the technical spec or the plan.
disable-model-invocation: true
---

# Spec promote

A shortcut. The work is described in the shared skill, [`../spec/SKILL.md`](../spec/SKILL.md). Read that first, then treat the request as **write the next document, then stop**.

Use [`../spec/stage-detection.md`](../spec/stage-detection.md):

- No technical spec yet: write it with [`../spec/stages/tech-specs.md`](../spec/stages/tech-specs.md).
- Technical spec but no phases: write the plan with [`../spec/stages/plan.md`](../spec/stages/plan.md).
- Both exist: say so, name the next step, and stop.
- A small page, an epic, or no folder: say that this does not apply, and why.

Write one document, not both. To get both, the user can use `/spec-auto-continue`.

Find the folder from the chat or an `@` path, as `/spec` does. Do not copy or redefine anything from the shared skill here.
