# Tech sibling portfolio — implementation plan

Phases for [tech-sibling-portfolio.spec.md](./tech-sibling-portfolio.spec.md).

**Status values:** `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

Two phases — emit bar and role copy first (work split item 1), then surviving template seeds (items 2–3). Split so promote guidance can verify before seeds change; template rewrites ship together because they only apply the decided fates.

| Phase | Status | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- |
| **1** | Done | Portfolio emit and role copy | High | automated | — | — |
| **2** | Done | Tech-only templates | Medium | automated | 1 | — |

## Phase 1 — Portfolio emit and role copy

**Tracker phase:** n/a

**Goal:** Tech promote states portfolio fates, UI fold-by-default with the D5 (ui emit examples) emit bar, and extended restatement; role copy describes UI as optional and tech-only.

**Covers:** G1 (sibling fates), G3 (emit match), R1 (portfolio fates), R3 (ui fold default), R4 (ui emit bar), R5 (restatement visuals), R8 (role copy)

**Read first:**

- [tech-sibling-portfolio.logic.md › R1 (portfolio fates)](./tech-sibling-portfolio.logic.md#r1-portfolio-fates)
- [tech-sibling-portfolio.logic.md › R3 (ui fold default)](./tech-sibling-portfolio.logic.md#r3-ui-fold-default)
- [tech-sibling-portfolio.logic.md › R4 (ui emit bar)](./tech-sibling-portfolio.logic.md#r4-ui-emit-bar)
- [tech-sibling-portfolio.logic.md › R5 (restatement visuals)](./tech-sibling-portfolio.logic.md#r5-restatement-visuals)
- [tech-sibling-portfolio.logic.md › R8 (role copy)](./tech-sibling-portfolio.logic.md#r8-role-copy)
- [tech-sibling-portfolio.logic.md › Workflows › Promote Tech without restating Design](./tech-sibling-portfolio.logic.md#promote-tech-without-restating-design)
- [tech-sibling-portfolio.spec.md › D4 (portfolio fates)](./tech-sibling-portfolio.spec.md#d4-portfolio-fates)
- [tech-sibling-portfolio.spec.md › D5 (ui emit examples)](./tech-sibling-portfolio.spec.md#d5-ui-emit-examples)

**Tier:** High — promote emit bar and restatement are a contract other stages and authors rely on

**Close:** automated

**Not in this phase:** Rewriting `templates/ui.md`, `templates/business-logic.md`, or `templates/contracts.md`; Present? / Depth wiring (S4 (promotion contract)); cite-once section surgery (S3 (lean structure)); historical corpus rewrites

**Deliverables:**

- `skills/spec/stages/tech-specs.md` — extend: portfolio fates; UI fold-default; D5 (ui emit examples) emit bar with concrete examples; restatement covers Design layout intent and wires; drop journey-coverage / Design-wire obligations that force a second Design pass in UI siblings
- `skills/spec/SKILL.md` — extend: skill role-map / tech-doc wording so UI stays named but optional and tech-only when fold-default needs it
- `skills/spec/templates/spec.md` — extend: Technical notes / role copy only where it still implies UI is a peer Design pass
- `spec_docs/README.md` — extend: UI row and Technical specs wording match tech-only + fold-default (Documenting changes)
- `skills/spec/templates/spec-docs-readme.md` — extend: same role copy as `spec_docs/README.md` when that seed still contradicts the portfolio

**Approach** (advisory):

1. In `skills/spec/stages/tech-specs.md` › Sibling emit bar, keep logic and contracts rows as the starting bar. Replace the UI row: default fold or `not needed`; emit only when binding interaction or state tables **plus** component paths exceed Design screen depth (D5 (ui emit examples)). Add short do / do-not examples next to that bar (path-only → no; i18n/a11y alone → fold; binding tables + paths beyond Design → emit).
2. Extend Restatement defect so re-authoring Design layout intent or wires is a fold-back defect. Keep goals / journeys / non-goals coverage.
3. Remove or rewrite promote quality lines that require `<slug>.ui.md` to restate every journey step or re-home wireframes as Tech’s primary job. Rare emit still may cite Design or `./<slug>.wire.html` as Design-owned reference.
4. Record D4 (portfolio fates) in stage prose a reviewer can name without opening S3 (lean structure) or S4 (promotion contract).
5. Align role copy in SKILL, Design Technical notes guidance, and both README seeds: UI is optional, tech-only, fold-by-default. Do not invent Present? enum or Depth-contract changes. Touch `spec-docs-readme.md` only when its text still contradicts.

**Do:**

```text
UI emit: binding interaction/state tables + component paths
         that exceed Design screen depth → may emit ui.md
UI default: fold into Technical notes or not needed
Restatement: Design layout intent / wires → fold-back defect
```

**Do not:** Emit `ui.md` because a surface is merely new or changed; invent Present? / Depth wiring; merge UI into contracts.

### Acceptance scenarios

- [x] **A1.1 — Fates are nameable from tech-specs**
  - Journey: Promote Tech without restating Design, step 1
  - Check: agent
  - Given `skills/spec/stages/tech-specs.md` after this phase
  - When a reviewer looks for portfolio guidance
  - Then they can name keep+slim for logic and contracts, UI keep-role + slim + fold-by-default, and Technical notes as fold home, without reading S3 (lean structure) or S4 (promotion contract)

- [x] **A1.2 — UI defaults to fold unless D5 (ui emit examples) is met**
  - Journey: Promote Tech without restating Design, step 3
  - Check: agent
  - Given the UI sibling emit bar after this phase
  - When Design already holds visual intent and only paths or i18n/a11y would be added
  - Then promote guidance defaults UI to fold or `not needed`, and path-only or i18n/a11y-alone MUST NOT force emit

- [x] **A1.3 — Binding tables plus paths may emit UI**
  - Journey: Promote Tech without restating Design, step 3
  - Check: agent
  - Given D5 (ui emit examples) examples in tech-specs
  - When binding interaction or state tables plus component paths exceed Design screen depth
  - Then emit of tech-only `<slug>.ui.md` is allowed

- [x] **A1.4 — Restatement covers Design visuals**
  - Journey: Promote Tech without restating Design, goes wrong
  - Check: agent
  - Given the restatement defect after this phase
  - When Tech would re-author Design layout intent or wires
  - Then that is a fold-back defect, and goals / journeys / non-goals coverage remains

- [x] **A1.5 — Role copy says UI is optional and tech-only**
  - Journey: Review Tech as a human after Design, steps 2–3
  - Check: agent
  - Given SKILL / README / Technical notes role copy touched by this phase
  - When a reviewer reads what UI is for
  - Then UI is described as optional and tech-only, not a required Design-peer sibling, and Present? / Depth wiring is not invented

### Done when

- [x] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/tech-sibling-portfolio/` from repo root)
- [x] UI emit bar no longer uses “surface new or significantly changed” alone
- [x] Project docs / README seeds updated per Documenting changes where role copy changed

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| High verify (validate on this folder) | automated | Close-out command result |
| A1.1–A1.5 | agent | Close-out note + cited paths / excerpts |

**Ask-before:** —

### Close-out

- Verified:
  - High verify: `/bin/sh skills/spec/scripts/validate spec_docs/tech-sibling-portfolio/` → exit 0
  - **A1.1:** `skills/spec/stages/tech-specs.md` › Sibling emit bar — **Portfolio fates (v1):** logic keep+slim; contracts keep+slim; UI keep role + slim + fold-by-default; Technical notes fold home (nameable without S3 (lean structure) or S4 (promotion contract))
  - **A1.2:** same file — UI emit row defaults fold/`not needed`; **Do not emit** bullets for surface-new-alone, path-only, and i18n/a11y-alone
  - **A1.3:** same file — **Do emit** when binding interaction/state tables **plus** component paths exceed Design screen depth (tech-only `ui.md`)
  - **A1.4:** same file — Restatement defect keeps goals/journeys/non-goals and adds Design layout intent/wires as fold-back; Writing section cites layout intent and wires
  - **A1.5:** `skills/spec/SKILL.md` UI role-map row “optional, tech-only” (D1 (ui slim fold)); `spec_docs/README.md` + `skills/spec/templates/spec-docs-readme.md` UI path/Technical specs wording; `skills/spec/templates/spec.md` Technical notes fold-home + no peer Design-pass implication. No Present?/Depth inventing (S4 (promotion contract) out of scope)
- Deviations: —
- Follow-ups: Phase 2 still owns `templates/ui.md`, `templates/business-logic.md`, `templates/contracts.md` slim/tech-only seeds (R2 (tech-only ui), R6 (logic slim notes), R7 (contracts slim notes))
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Tech-only templates

**Tracker phase:** n/a

**Goal:** Surviving seeds match the portfolio: tech-only `ui.md`; logic and contracts keep their jobs with author notes that forbid Design restatement.

**Covers:** G1 (sibling fates), G2 (ui role), G3 (emit match), R2 (tech-only ui), R6 (logic slim notes), R7 (contracts slim notes)

**Read first:**

- [tech-sibling-portfolio.logic.md › R2 (tech-only ui)](./tech-sibling-portfolio.logic.md#r2-tech-only-ui)
- [tech-sibling-portfolio.logic.md › R6 (logic slim notes)](./tech-sibling-portfolio.logic.md#r6-logic-slim-notes)
- [tech-sibling-portfolio.logic.md › R7 (contracts slim notes)](./tech-sibling-portfolio.logic.md#r7-contracts-slim-notes)
- [tech-sibling-portfolio.spec.md › D1 (ui slim fold)](./tech-sibling-portfolio.spec.md#d1-ui-slim-fold)
- [tech-sibling-portfolio.spec.md › D2 (logic contracts keep)](./tech-sibling-portfolio.spec.md#d2-logic-contracts-keep)
- [tech-sibling-portfolio.spec.md › Glossary](./tech-sibling-portfolio.spec.md#glossary)

**Tier:** Medium — local seed redesign inside decided fates; nearby template patterns exist

**Close:** automated

**Not in this phase:** Further tech-specs emit-bar edits (phase 1); Present? / Depth contract (S4 (promotion contract)); cite-once order surgery (S3 (lean structure)); merging UI into contracts; making wires binding

**Deliverables:**

- `skills/spec/templates/ui.md` — extend: tech-only seed (components, routes or IA, binding interactions and states, i18n keys, implementable a11y); drop journey restatement, Design-owned layout prose, and wireframe blocks; cite Design or companion reference for layout and wires
- `skills/spec/templates/business-logic.md` — extend: author notes forbid restating Design goals, journeys, non-goals, layout intent, or wires; keep rules / workflows / states job
- `skills/spec/templates/contracts.md` — extend: same restatement forbid notes; keep types / commands / storage job; do not absorb UI tech detail

**Approach** (advisory):

1. Rewrite `skills/spec/templates/ui.md` around implementable surfaces: component paths, routes or IA, binding interaction and state tables, optional i18n and a11y. Open with cite-Design for layout and wires. Remove Journey steps covered as a Design restatement table; remove Layout and Wireframe sections that re-author Design.
2. Keep Information architecture / Components / Interactions / States when they are implementable detail beyond Design screen depth.
3. In `business-logic.md` and `contracts.md` HTML author notes (or equivalent seed guidance), forbid restating Design-owned facts listed in R6 (logic slim notes) and R7 (contracts slim notes). Do not redesign their section models.
4. Confirm the skill role-map in `SKILL.md` still names `ui.md` so a rare emit has a land-in (preserve from R2 (tech-only ui)).

**Do:**

```text
ui.md seed: components, routes/IA, binding interactions/states, i18n, a11y
ui.md cites: Design (or companion) for layout and wires
logic/contracts: same jobs; author notes forbid Design restatement
```

**Do not:** Keep journey coverage tables or wireframe blocks as required UI seed sections; merge UI into contracts.

### Acceptance scenarios

- [x] **A2.1 — UI seed is tech-only**
  - Journey: Review Tech as a human after Design, step 1
  - Check: agent
  - Given `skills/spec/templates/ui.md` after this phase
  - When a reviewer opens the seed
  - Then it holds implementable UI detail and does not lead with journey tables, Design layout prose, or wireframe blocks

- [x] **A2.2 — Rare emit cites Design for visuals**
  - Journey: Promote Tech without restating Design, step 4
  - Check: agent
  - Given the rewritten UI seed
  - When `<slug>.ui.md` is emitted
  - Then the seed instructs citing Design or a Design-owned companion for layout and wires

- [x] **A2.3 — Logic and contracts slim notes**
  - Journey: Promote Tech without restating Design, step 2
  - Check: agent
  - Given `templates/business-logic.md` and `templates/contracts.md` after this phase
  - When an author fills those siblings
  - Then author guidance forbids restating Design goals, journeys, non-goals, layout intent, or wires, and each sibling’s job is unchanged

### Done when

- [x] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/tech-sibling-portfolio/` from repo root)
- [x] UI seed no longer requires Journey steps covered or Wireframe as Design restatement
- [x] Logic and contracts seeds still describe rules/workflows and types/commands/storage

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Medium verify (validate on this folder) | automated | Close-out command result |
| A2.1–A2.3 | agent | Close-out note + cited paths / excerpts |

**Ask-before:** —

### Close-out

- Verified:
  - Medium verify: `/bin/sh skills/spec/scripts/validate spec_docs/tech-sibling-portfolio/` → exit 0
  - **A2.1:** `skills/spec/templates/ui.md` — no Journey steps covered, Layout, or Wireframe sections; leads with implementable IA / Interactions / States / Copy / a11y
  - **A2.2:** same seed — top author note + **Design reference** cite Design or companion for layout and wires; body says do not restate Design-owned layout or wireframes
  - **A2.3:** `skills/spec/templates/business-logic.md` and `contracts.md` author notes MUST NOT restate Design goals/journeys/non-goals/layout intent/wires; jobs remain rules/workflows/states and types/commands/storage; contracts forbids absorbing UI tech detail. Role-map UI land-in preserved in `skills/spec/SKILL.md`
- Deviations: —
- Follow-ups: —
- Blocked:
- Ran while awaiting: —

## Risks

- **Fold-default under-emit.** Strict D5 (ui emit examples) may leave real component work folded. Mitigation: phase 1 spells concrete do/do-not examples beside the UI emit bar (Concerns › Fold-default under-emit).
