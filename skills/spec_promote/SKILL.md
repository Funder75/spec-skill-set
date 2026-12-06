---
name: spec_promote
description: >-
  Promote to tech specs or implementation phases (by Progress).
disable-model-invocation: true
---

# Spec promote

Thin entry for promote. Routes by Progress the same way `/spec` Stage detection does. Does not own stage behaviour.

1. Read the shared skill at [`../spec/SKILL.md`](../spec/SKILL.md).
2. Resolve folder / slug from chat context or an `@` path the same way `/spec` does.
3. Use shared **Stage detection** (Progress / `tech` from the progressive root; epic check first). Do not invent a third promote path. Do not bootstrap from this peer.

Happy path (same as `/spec next` promote offers):

- No `spec_docs` tree / tree README yet → stop with Stage detection’s “no spec yet” wording. Do not bootstrap.
- When `<slug>.epic.md` is present → refuse with Stage detection epic Refusal (do not open tech-specs or plan).
- When `<slug>.tech.md` is missing and root `tech` is `pending` or `skipped` (or the `tech` key is absent on an older root) → run promote to tech specs ([`../spec/stages/tech-specs.md`](../spec/stages/tech-specs.md)), including when `progress` is already `plan` or later (shared skill leaves Progress unchanged after that write).
- Else when `progress: design` → run promote to tech specs ([`../spec/stages/tech-specs.md`](../spec/stages/tech-specs.md)).
- Else when `progress: tech` → run promote to implementation phases ([`../spec/stages/plan.md`](../spec/stages/plan.md)).
- Else when `progress: plan` or later and tech is already emitted → refuse with Stage detection next-step wording (implement / archive as appropriate).
- Any other Progress / `tech` / file combo → follow shared Stage detection / Infer for that folder; do not invent peer-only branches.

“Tech file missing” means no `<slug>.tech.md` on disk. If the progressive root is missing, follow shared create/resume rules before promote. Do not run both promote stages in one invoke unless session auto-continue is already armed and open-questions rules allow chaining (shared skill owns that mode).

Do not copy `stages/`, `templates/`, or validate scripts into this peer folder. Do not redefine gates, Progress, or validate rules.
