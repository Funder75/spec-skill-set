---
kind: feature
epic: n/a
depends_on: n/a
work_item: n/a
tracker_spec_url: n/a
progress: archived
tech: emitted
---

# Open questions split

- **Design:** [open-questions-split.design.md](./open-questions-split.design.md)
- **Tech:** [open-questions-split.tech.md](./open-questions-split.tech.md)

## Source

> From `spec_docs/todos.md` — Open questions should mean different things on Design and Tech; today’s Design Open questions move to Tech; Design Open questions are redesigned; promote may proceed with open Design questions only after an explicit confirm.

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Design product questions | Done | Medium | automated | — | — | n/a |
| 2 | Tech Blocks and soft promote | Done | High | automated | 1 | — | n/a |

## Phase 1 — Design product questions

**Goal:** Design Open questions are product-or-behaviour forks only, with no phase Blocks field, and Q identity rules stay intact across skill and create guidance.

**Covers:**

- G1 (design meaning)
- G5 (skill wiring)
- Shared/R1 (q identity)
- SL1 (design product questions)
- SL1/R1 (design product only)

**Read first:**

- [open-questions-split.tech.md › Shared](./open-questions-split.tech.md#shared)
- [open-questions-split.tech.md › SL1 (design product questions)](./open-questions-split.tech.md#sl1-design-product-questions)

**Tier reason:** Medium — reshape Design Open questions fields and create guidance across several skill files with a clear pattern.

**Not in this phase:** Tech Open questions section; implement Blocks scan homes; soft promote confirm; README citation homes for Tech.

**Approach** (advisory):

1. Land Shared/R1 (q identity) in SKILL and writing-style IDs prose.
2. Reshape Design Open questions and create / design-quality guidance per SL1/R1 (design product only).

### Acceptance scenarios

- [x] **A1.1 — Design Open questions drop Blocks**
  - Journey: Design and promote, step 1
  - Check: agent
  - Given the Design template Open questions section
  - When phase 1 lands
  - Then the section records product or behaviour forks with Priority and Owner, and has no Blocks field for phase or gate blockers

- [x] **A1.2 — Create stops Design phase Blocks**
  - Journey: Design and promote, step 1
  - Check: agent
  - Given create-spec Writing guidance for Open questions
  - When phase 1 lands
  - Then create no longer tells authors to put phase Blocks on Design Q items

- [x] **A1.3 — Ready check leaves Design Blocks**
  - Journey: —
  - Check: agent
  - Given design-quality Ready to implement
  - When phase 1 lands
  - Then that checklist does not require Design Q items to set Blocks for implement readiness

- [x] **A1.4 — Q identity stays full form**
  - Journey: —
  - Check: agent
  - Given SKILL and writing-style IDs prose
  - When phase 1 lands
  - Then open questions still use `Qn (short name)`, share one numbering sequence per folder, and bare `Q1` remains a defect

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/open-questions-split/`
- [x] Design template, create-spec, design-quality, SKILL IDs, and writing-style match SL1/R1 (design product only) and Shared/R1 (q identity)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Validate | automated | Validate script exit 0 |
| A1.1 — Design Open questions drop Blocks | agent | Close-out note + path to `templates/design.md` Open questions |
| A1.2 — Create stops Design phase Blocks | agent | Close-out note + path to `stages/create-spec.md` |
| A1.3 — Ready check leaves Design Blocks | agent | Close-out note + path to `design-quality.md` |
| A1.4 — Q identity stays full form | agent | Close-out note + paths to `SKILL.md` and `writing-style.md` IDs |

**Ask-before:** —

### Close-out

- Verified:
  - Validate exit 0 for `spec_docs/open-questions-split/`
  - A1.1 — Design Open questions: Priority + Owner only, no Blocks — `skills/spec/templates/design.md` › `## Open questions`
  - A1.2 — Create records product/behaviour forks with Priority and Owner; no phase Blocks — `skills/spec/stages/create-spec.md` › Write `<slug>.design.md` (Writing prose)
  - A1.3 — Ready to implement no longer requires Design Q Blocks — `skills/spec/design-quality.md` › Ready to implement
  - A1.4 — Full-form `Qn (short name)`, one folder sequence, bare `Q1` defect — `skills/spec/SKILL.md` › Spec docs › IDs; `skills/spec/writing-style.md` › IDs
- Deviations: —
- Follow-ups: Phase 2 owns Tech Open questions, implement/plan Blocks scan homes, soft promote, and README citation homes
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Tech Blocks and soft promote

**Goal:** Tech holds Blocks-style Open questions, implement and plan scan Tech (+ root) for Blocks, soft promote requires an explicit confirm, and post-lock / citation homes match the split.

**Covers:**

- G2 (tech meaning)
- G3 (promote confirm)
- G4 (post-lock homes)
- G5 (skill wiring)
- Shared/R2 (open cite resolve)
- Shared/R3 (post-lock product root)
- SL2 (tech blocks questions)
- SL2/R1 (tech may hold questions)
- SL2/R2 (discover to tech)
- SL2/R3 (blocks scan homes)
- SL2/R4 (phase one blocks)
- SL3 (promote soft confirm)
- SL3/R1 (list and ask)
- SL3/R2 (confirm then write)

**Read first:**

- [open-questions-split.tech.md › Shared](./open-questions-split.tech.md#shared)
- [open-questions-split.tech.md › SL2 (tech blocks questions)](./open-questions-split.tech.md#sl2-tech-blocks-questions)
- [open-questions-split.tech.md › SL3 (promote soft confirm)](./open-questions-split.tech.md#sl3-promote-soft-confirm)

**Tier reason:** High — soft promote gate and implement Blocks home change; mistakes can pass validate then fail at promote or implement.

**Not in this phase:** Design Open questions field reshape already done in phase 1.

**Approach** (advisory):

1. Land Shared/R2 (open cite resolve) and Shared/R3 (post-lock product root) in SKILL, root template, README markers, plan, implement, and tech-specs.
2. Add Tech Open questions and Blocks scan homes per SL2/R1 (tech may hold questions) through SL2/R4 (phase one blocks).
3. Add soft promote list-and-ask then confirm-then-write per SL3/R1 (list and ask) and SL3/R2 (confirm then write).

### Acceptance scenarios

- [x] **A2.1 — Tech may hold Blocks-style Open questions**
  - Journey: Design and promote, step 4
  - Check: agent
  - Given the Tech template and tech-specs Writing guidance
  - When phase 2 lands
  - Then Tech allows an optional Open questions section with Priority, Blocks, and Owner, and omit when empty is required

- [x] **A2.2 — Implement scans Tech and root for Blocks**
  - Journey: Implement with Blocks, steps 1–3
  - Check: agent
  - Given implement Phase selection and the default read set
  - When phase 2 lands
  - Then the Blocks scan names Tech Open questions and root Open questions, and does not treat Design product Open questions as phase Blocks by default

- [x] **A2.3 — Soft promote lists open Design questions**
  - Journey: Design and promote, step 3
  - Check: agent
  - Given promote to tech with at least one Design Open question still open
  - When the author asks to promote
  - Then the agent lists each remaining `Qn (short name)` with its one-line ask and asks for explicit confirm before writing Tech or changing Progress

- [x] **A2.4 — Soft promote stops without confirm**
  - Journey: Design and promote, step 5
  - Check: agent
  - Given open Design questions and no explicit confirm
  - When promote would write
  - Then promote stops with no Tech write and Progress unchanged

- [x] **A2.5 — Post-lock product stays on root; tech on Tech**
  - Journey: Implement with Blocks, step 1
  - Check: agent
  - Given Design is locked and a new gap is found
  - When the agent records the question
  - Then product or behaviour gaps go under root Open questions, and technical or phase-blocking gaps go under Tech Open questions (see Shared/R3 (post-lock product root))

- [x] **A2.6 — Open cite resolves three homes**
  - Journey: —
  - Check: agent
  - Given an `> **Open:** Qn (short name)` pointer
  - When a reader resolves it
  - Then search order is Design, then Tech when present, then root Open questions when present, and README markers name all three homes

- [x] **A2.7 — Plan ready checks use Tech Blocks**
  - Journey: —
  - Check: agent
  - Given plan ready / Pre-flight checks and design-quality phase-one Blocks rule
  - When phase 2 lands
  - Then a remaining Q may stay only when Tech or root Blocks does not include phase 1, not Design Blocks

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/open-questions-split/`
- [x] Tech template, tech-specs, plan, implement, analysis-checklist, SKILL, root template, and README markers match Shared/R2 (open cite resolve), Shared/R3 (post-lock product root), SL2 (tech blocks questions), and SL3 (promote soft confirm)
- [x] `spec_docs/README.md` and `skills/spec/templates/spec-docs-readme.md` Open cite markers updated per Documenting changes

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Validate | automated | Validate script exit 0 |
| A2.1 — Tech may hold Blocks-style Open questions | agent | Close-out note + paths to `templates/tech.md` and `stages/tech-specs.md` |
| A2.2 — Implement scans Tech and root for Blocks | agent | Close-out note + path to `stages/implement.md` |
| A2.3 — Soft promote lists open Design questions | agent | Close-out note + path to `stages/tech-specs.md` Preconditions / Wait |
| A2.4 — Soft promote stops without confirm | agent | Close-out note + path to `stages/tech-specs.md` |
| A2.5 — Post-lock product stays on root; tech on Tech | agent | Close-out note + paths covering Shared/R3 (post-lock product root) Lands in |
| A2.6 — Open cite resolves three homes | agent | Close-out note + paths to SKILL IDs and README Reading markers |
| A2.7 — Plan ready checks use Tech Blocks | agent | Close-out note + paths to `stages/plan.md` and `design-quality.md` |

**Ask-before:** —

### Close-out

- Verified:
  - High-tier approach: soft promote lists Design Qs and stops without explicit confirm; Blocks gates move to Tech (+ root), with phase-1 remainder rule restored on Tech/root (SL2/R4 (phase one blocks))
  - Validate exit 0 for `spec_docs/open-questions-split/`
  - A2.1 — Tech optional Open questions with Priority, Blocks, Owner; omit when empty — `skills/spec/templates/tech.md` › `## Open questions`; `skills/spec/stages/tech-specs.md` › Writing + Emit after settlement
  - A2.2 — Blocks scan Tech + root, not Design by default — `skills/spec/stages/implement.md` › Preconditions step 3; Phase selection step 4; `skills/spec/SKILL.md` › Read only; `skills/spec/analysis-checklist.md` › Open vs blocker
  - A2.3 — Soft promote lists each remaining `Qn (short name)` + ask, Fixed-choice confirm — `skills/spec/stages/tech-specs.md` › Preconditions; Wait for approve or edit
  - A2.4 — Without confirm: no Tech write, Progress unchanged — `skills/spec/stages/tech-specs.md` › Preconditions; Wait; Emit after settlement (SL3/R1 (list and ask), SL3/R2 (confirm then write))
  - A2.5 — Post-lock product → root; technical/phase-blocking → Tech — `skills/spec/SKILL.md` › Locked design; `skills/spec/templates/root.md` › `## Open questions`; `skills/spec/stages/tech-specs.md` › Locked design + Close to the code; `skills/spec/stages/plan.md`; `skills/spec/stages/implement.md` › Locked design
  - A2.6 — Open cite Design → Tech → root; README markers name all three — `skills/spec/SKILL.md` › Spec docs › IDs; `spec_docs/README.md` › Reading these docs; `skills/spec/templates/spec-docs-readme.md` › Reading these docs
  - A2.7 — Remaining Q OK only when Tech/root Blocks ≠ phase 1 — `skills/spec/stages/plan.md` › Ready to implement; `skills/spec/design-quality.md` › Ready to implement › Open questions Blocks
- Deviations: —
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —