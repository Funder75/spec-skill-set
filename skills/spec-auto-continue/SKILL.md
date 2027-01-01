---
name: spec-auto-continue
description: >-
  Carry on until the plan is ready, and stop before building.
disable-model-invocation: true
---

# Spec auto-continue

A shortcut. The work is described in the shared skill, [`../spec/SKILL.md`](../spec/SKILL.md). Read that first, then treat the request as **continue, and set `run` to `until ready to build`**.

Use [`../spec/stage-detection.md`](../spec/stage-detection.md). When the design is not approved yet, show it once and wait. Then carry on through the technical spec and the plan, show the plan, and stop. This shortcut never starts the build.

Stop earlier only for the reasons in [`../spec/running.md`](../spec/running.md). Then ask, and carry on by yourself after the answer. If the plan already exists, say that the spec is ready to build. An epic has nothing to carry on with.

Find the folder from the chat or an `@` path, as `/spec` does. Do not copy or redefine anything from the shared skill here.
