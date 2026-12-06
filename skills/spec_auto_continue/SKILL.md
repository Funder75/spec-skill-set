---
name: spec_auto_continue
description: >-
  Arm session auto-continue and chain until ready to implement.
disable-model-invocation: true
---

# Spec auto continue

Thin entry that arms session auto-continue and chains. Does not own stage behaviour.

1. Read the shared skill at [`../spec/SKILL.md`](../spec/SKILL.md).
2. Arm session auto-continue for this run (same mode as clear “auto-continue” / “keep going until ready to implement” wording) — Infer › Session auto-continue (clear wording).
3. Chain from the named folder’s current Progress under Stage detection › Session auto-continue. Resolve folder / slug from chat context or an `@` path the same way `/spec` does.

Must follow shared open-questions halt, cold-reader ask-person halt, and stop-before-implement rules. Must not implement or archive under this peer.

- When the folder is already ready to implement → report that next step; do not chain, implement, or archive.
- When any open question remains → stop, list each item; do not soft-promote-confirm past them.
- When `<slug>.epic.md` is present → refuse with Stage detection epic Refusal (epics have no pre-implement runway).
- Do not invent a second chaining doctrine, durable frontmatter flag, or stage file. Shared skill owns the mode.
- On ordinary create / create-spec-for in the same run: if this peer already armed the mode, do not ask the create Fixed-choice again (shared Infer rule).

Do not copy `stages/`, `templates/`, or validate scripts into this peer folder. Do not redefine gates, Progress, or validate rules.
