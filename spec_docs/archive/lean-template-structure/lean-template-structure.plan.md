# Lean template structure — implementation plan

Phases for [lean-template-structure.spec.md](./lean-template-structure.spec.md).

**Status values:** `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

Three phases — maps and cite-once first (work split items 1–2), then README lean and stage parity as siblings after maps land (items 3–4). Split so template maps can verify before README/stage edits; README and stages are unrelated surfaces that both need the maps done.

| Phase | Status | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- |
| **1** | Done | Section maps and cite-once | Medium | automated | — | — |
| **2** | Done | README seed lean | Low | automated | 1 | 3 |
| **3** | Done | Stage emit parity | Low | automated | 1 | 2 |

## Phase 1 — Section maps and cite-once

**Tracker phase:** n/a

**Goal:** Surviving Design, Tech, plan, and epic templates match the Section maps; writing style forbids parallel restatement; epic seed stays seed-sized vs child Design.

**Covers:** G1 (section maps), G2 (cite once), G3 (audience skim), R1 (section maps), R2 (merge first), R3 (cite once), R4 (epic seed size), R5 (audience skim), R6 (plan trace cite), R9 (no role reopen)

**Read first:**

- [lean-template-structure.logic.md › R1 (section maps)](./lean-template-structure.logic.md#r1-section-maps)
- [lean-template-structure.logic.md › R2 (merge first)](./lean-template-structure.logic.md#r2-merge-first)
- [lean-template-structure.logic.md › R3 (cite once)](./lean-template-structure.logic.md#r3-cite-once)
- [lean-template-structure.logic.md › R4 (epic seed size)](./lean-template-structure.logic.md#r4-epic-seed-size)
- [lean-template-structure.logic.md › R5 (audience skim)](./lean-template-structure.logic.md#r5-audience-skim)
- [lean-template-structure.logic.md › R6 (plan trace cite)](./lean-template-structure.logic.md#r6-plan-trace-cite)
- [lean-template-structure.logic.md › R9 (no role reopen)](./lean-template-structure.logic.md#r9-no-role-reopen)
- [lean-template-structure.logic.md › Section maps](./lean-template-structure.logic.md#section-maps)
- [lean-template-structure.spec.md › D4 (merge first)](./lean-template-structure.spec.md#d4-merge-first)

**Tier:** Medium — merge vs cite and audience order are local choices inside known maps across coupled templates

**Close:** automated

**Not in this phase:** Shortening `spec-docs-readme.md` or live `spec_docs/README.md` (phase 2); stage emit name/order edits (phase 3); Present? / Depth wiring (S4 (promotion contract)); implement-time phase packet lean (S9 (lean handoff)); reopening sibling roles (D3 (no role reopen))

**Deliverables:**

- `skills/spec/templates/spec.md` — extend: apply Design Section map; fold Screen depth into journeys; keep Progress / Depth / Doc index out of Design emit; stakeholder skim order unchanged
- `skills/spec/templates/business-logic.md` — extend: apply Logic map; Rules-first skim; cite Design for goals / journeys / layout / wires
- `skills/spec/templates/contracts.md` — extend: apply Contracts map; types/commands-first skim; cite Design or UI sibling; no absorb of UI into contracts
- `skills/spec/templates/ui.md` — extend: apply UI map only; keep Design reference + surfaces; do not reintroduce journey/layout/wire dump; R9 (no role reopen)
- `skills/spec/templates/implementation-plan.md` — extend: apply Plan map; agent-first skim; acceptance Trace cites Design (R6 (plan trace cite)); drop full journey / expected-behaviour dump
- `skills/spec/templates/epic.md` — extend: apply Epic map; seed vs child non-duplication (R4 (epic seed size))
- `skills/spec/writing-style.md` — extend: cite-once doctrine across Design / Tech / plan; epic↔child pointer via R4 (epic seed size); do not duplicate Section maps as a second doctrine

**Approach** (advisory):

1. Walk [Section maps](./lean-template-structure.logic.md#section-maps) template by template. Prefer structural merge for same-concern headings (D4 (merge first)); cite across owning docs.
2. In Design, fold Screen depth bullets into journeys (or one short adjacent block under journeys). Do not restore Progress / Depth / Doc index on Design.
3. In plan acceptance guidance, require Journey / behaviour Trace + short Given/When/Then. Forbid pasting full Design journey or Expected behaviour paragraphs.
4. In writing-style, add a short Cite-once section: settled facts live in one owner; other docs cite full ID or path. Point epic seed size at R4 (epic seed size) / epic template, not a second map.
5. Leave stage files alone in this phase even if HTML comments rename a section — phase 3 owns emit parity.

**Do:**

```text
Same-concern in one template → merge (fold heading)
Across Design ↔ Tech ↔ plan → cite owner (full ID or path)
Epic suggested-spec → seed bullets + Outcomes only
```

**Do not:** Cite-only leave two empty same-concern headings; reintroduce Design gate scaffolding; retire or invent sibling roles.

### Acceptance scenarios

- [x] **A1.1 — Design map is nameable and stakeholder-first**
  - Journey: Stakeholder skims Design without restated Tech, steps 1–2
  - Check: agent
  - Given `skills/spec/templates/spec.md` after this phase
  - When a reviewer names the Design Section map and skim order
  - Then Screen depth is merged into journeys (or one adjacent block), Progress / Depth / Doc index stay absent from Design emit, and TL;DR → problem → goals → journeys lead without Tech-owned tables in the primary skim

- [x] **A1.2 — Tech and plan cite Design instead of restating**
  - Journey: Implementer opens Tech and plan without re-reading Design prose, steps 1–3
  - Check: agent
  - Given logic, contracts, ui, and plan templates after this phase
  - When author notes describe goals, journeys, layout, or wires
  - Then they cite Design (or UI sibling where UI owns detail), and plan acceptance Trace uses Journey / behaviour list form without pasting full Design prose

- [x] **A1.3 — Cite-once is in writing style**
  - Journey: Implementer opens Tech and plan without re-reading Design prose, step 2
  - Check: agent
  - Given `skills/spec/writing-style.md` after this phase
  - When an author would re-author a settled Design fact in Tech or plan
  - Then writing style forbids that by default and requires a cite to the owning doc (full ID or path)

- [x] **A1.4 — Epic seed stays seed-sized**
  - Journey: — (R4 (epic seed size))
  - Check: agent
  - Given `skills/spec/templates/epic.md` after this phase
  - When a reviewer reads Suggested specs seed guidance
  - Then the seed is long enough to drive create spec for, not a replacement for child Design (no full journeys / behaviour dump / plan-ready acceptance prose)

### Done when

- [x] Tier verify passes (Project conventions in `spec_docs/README.md`)
- [x] Every surviving template in Touched paths has its Section map applied (keep / merge / cite / drop visible in seed or author notes)
- [x] Writing style includes cite-once; epic template bounds seed vs child

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low/Medium verify (`validate` on this folder) | automated | Close-out command result |
| A1.1–A1.4 | agent | Close-out note + template / writing-style paths |

**Ask-before:** —

### Close-out

- Verified: `sh skills/spec/scripts/validate spec_docs/lean-template-structure/` → exit 0 (pass). A1.1 — Design Section map + Screen depth merge + no Progress/Depth/Doc index on emit; evidence `skills/spec/templates/spec.md`. A1.2 — logic/contracts/ui/plan cite Design (UI sibling where needed); plan Trace forbids full journey/expected-behaviour dump; evidence `skills/spec/templates/business-logic.md`, `contracts.md`, `ui.md`, `implementation-plan.md`. A1.3 — Cite-once section forbids parallel restatement; evidence `skills/spec/writing-style.md` › Cite-once. A1.4 — Suggested specs seed bounded by R4 (epic seed size); evidence `skills/spec/templates/epic.md` › Suggested specs.
- Deviations: —
- Follow-ups: Phase 2 owns README seed lean; phase 3 owns stage emit name/order parity if any rename needs it.
- Blocked: —
- Ran while awaiting: —

## Phase 2 — README seed lean

**Tracker phase:** n/a

**Goal:** README seed process copy is short; skill wins on conflict; live `spec_docs/README.md` matches when it still carries the fat process copy.

**Covers:** G4 (readme seed), R7 (readme seed lean), D1 (approach b), D2 (skill wins readme)

**Read first:**

- [lean-template-structure.logic.md › R7 (readme seed lean)](./lean-template-structure.logic.md#r7-readme-seed-lean)
- [lean-template-structure.logic.md › Section maps › README seed](./lean-template-structure.logic.md#readme-seed--templatesspec-docs-readmemd)
- [lean-template-structure.spec.md › D1 (approach b)](./lean-template-structure.spec.md#d1-approach-b)
- [lean-template-structure.spec.md › D2 (skill wins readme)](./lean-template-structure.spec.md#d2-skill-wins-readme)

**Tier:** Low — cuts are decided; maps name keep vs merge → short pointer

**Close:** automated

**Not in this phase:** Template section surgery (phase 1); stage emit parity (phase 3); wiping Project conventions answers; making the project README the process authority

**Deliverables:**

- `skills/spec/templates/spec-docs-readme.md` — extend: keep role/path table and Project conventions; merge long How to use / Reading into short Depth/Kind pointers + skill-wins; drop status-vocabulary dump
- `spec_docs/README.md` — extend: same process cuts when still fat; preserve filled Project conventions (Documenting changes)

**Approach** (advisory):

1. Keep the role/path table and the whole Project conventions block (including filled answers on the live README).
2. Replace long How to use / status-vocabulary prose with short Depth/Kind one-liners and an explicit skill-wins line (D2 (skill wins readme)).
3. Keep Reading markers lean (marker table only); drop duplicate process that already lives in the skill.
4. Diff live `spec_docs/README.md` against the seed after the cut. Align process copy only; do not reset convention placeholders that already have answers.

### Acceptance scenarios

- [x] **A2.1 — New project gets a short seed**
  - Journey: New project bootstraps from a short README seed, steps 1–3
  - Check: agent
  - Given `skills/spec/templates/spec-docs-readme.md` after this phase
  - When someone copies or regenerates from the seed
  - Then they get role/path overview + Project conventions placeholders, not a second full process guide, and the seed states (or keeps clear) that the skill wins on conflict

- [x] **A2.2 — Live README aligned without wiping conventions**
  - Journey: New project bootstraps from a short README seed, step 1
  - Check: agent
  - Given `spec_docs/README.md` after this phase
  - When process copy was still fat before the phase
  - Then process copy matches the lean seed shape, and Project conventions answers remain

### Done when

- [x] Tier verify passes (Project conventions in `spec_docs/README.md`)
- [x] Project docs / other markdown updated per Documenting changes (`spec-docs-readme.md` + live `spec_docs/README.md`)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low verify (`validate` on this folder) | automated | Close-out command result |
| A2.1–A2.2 | agent | Close-out note + README paths |

**Ask-before:** —

### Close-out

- Verified: `sh skills/spec/scripts/validate spec_docs/lean-template-structure/` → exit 0 (pass). A2.1 — seed keeps role/path table + Project conventions placeholders; How to use / Reading lean (Depth/Kind one-liners + skill-wins); no status-vocabulary dump; evidence `skills/spec/templates/spec-docs-readme.md`. A2.2 — live process copy matches lean seed shape; filled Project conventions preserved (Work items prose, Verify tiers validate commands, Documenting changes, Other commands); evidence `spec_docs/README.md`.
- Deviations: —
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —

## Phase 3 — Stage emit parity

**Tracker phase:** n/a

**Goal:** Stages that name template sections match the post-lean maps; no Present?/Depth or phase-packet work.

**Covers:** G1 (section maps), G3 (audience skim), R8 (stage parity only)

**Read first:**

- [lean-template-structure.logic.md › R8 (stage parity only)](./lean-template-structure.logic.md#r8-stage-parity-only)
- [lean-template-structure.logic.md › Section maps](./lean-template-structure.logic.md#section-maps)
- [lean-template-structure.spec.md › Concerns › Stage churn](./lean-template-structure.spec.md#concerns)

**Tier:** Low — name/order parity only; R8 (stage parity only) forbids inventing new contracts

**Close:** automated

**Not in this phase:** Further template lean beyond phase 1; README cuts (phase 2); Present? / Depth contract (S4 (promotion contract)); implement phase-packet lean (S9 (lean handoff)); sibling role reopen

**Deliverables:**

- `skills/spec/stages/*` — extend only when phase 1 renamed or reordered a section those stages emit or cite: update names/order to match; skip when no rename

**Approach** (advisory):

1. Diff phase 1 template heading / HTML-comment names against `create-spec.md`, `tech-specs.md`, `plan.md`, and any other stage that names those sections.
2. Patch only mismatches. Do not invent Present? / Depth wiring or change implement phase-packet shape.
3. If no stage names a renamed section, Close-out records skip with paths checked.

### Acceptance scenarios

- [x] **A3.1 — Stage emit names match maps**
  - Journey: Stakeholder skims Design without restated Tech, goes wrong (gate scaffolding)
  - Check: agent
  - Given stages after this phase and the Section maps from phase 1
  - When a stage emits or cites a section this child remapped
  - Then the stage uses the new name/order, and no Present? / Depth or phase-packet lean was invented

- [x] **A3.2 — No-op when nothing renamed**
  - Journey: —
  - Check: agent
  - Given phase 1 left stage-cited names unchanged
  - When this phase runs
  - Then Close-out records skip (paths checked) and stages are unchanged beyond that audit

### Done when

- [x] Tier verify passes (Project conventions in `spec_docs/README.md`)
- [x] Every stage that named a remapped section matches the map, or Close-out documents skip

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low verify (`validate` on this folder) | automated | Close-out command result |
| A3.1–A3.2 | agent | Close-out note + stage paths (or skip list) |

**Ask-before:** —

### Close-out

- Verified: `sh skills/spec/scripts/validate spec_docs/lean-template-structure/` → exit 0 (pass). A3.1 — remapped Screen depth → under User journeys (no peer `## Screen depth`); plan Trace cite (no full journey / Expected behaviour dump); tech UI emit bar cites Design journeys; evidence `skills/spec/stages/create-spec.md`, `plan.md`, `tech-specs.md`. No Present?/Depth wiring or implement phase-packet lean. A3.2 — skip (paths checked, no remapped section names cited): `implement.md`, `audit.md`, `explore.md`, `fill-conventions.md`, `linear-sync.md`.
- Deviations: —
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —

## Risks

- **Stage churn beyond parity.** Mitigation: R8 (stage parity only); phase 3 Ask-before stays `—` but Done when forbids Present?/Depth and phase-packet edits — record any temptation as Follow-up to S4 (promotion contract) / S9 (lean handoff).
