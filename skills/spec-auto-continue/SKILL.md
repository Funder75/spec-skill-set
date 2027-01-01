---
name: spec-auto-continue
description: >-
  Carry on until the plan is ready, and stop before building.
disable-model-invocation: true
---

# Spec auto-continue

A shortcut. The work is described in the shared skill, [`../spec/SKILL.md`](../spec/SKILL.md). Read that first, then treat the request as **continue, and stop before any code is written**.

Use [`../spec/stage-detection.md`](../spec/stage-detection.md) and carry on through the technical spec and the plan. Using this shortcut approves the design as it is. It does not approve anything on the **Always ask first** list, and it does not start the build or the archive.

Stop earlier only for the reasons in [`../spec/running.md`](../spec/running.md). Then ask, and carry on by yourself after the answer. If the plan already exists, say that the spec is ready to build. A small page has no plan: get it approved and stop there. An epic has nothing to carry on with.

Find the folder from the chat or an `@` path, as `/spec` does. Do not copy or redefine anything from the shared skill here.
