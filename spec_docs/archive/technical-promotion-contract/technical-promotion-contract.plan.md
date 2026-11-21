# Technical promotion contract — implementation plan

Phases for [technical-promotion-contract.spec.md](./technical-promotion-contract.spec.md).

**Status values:** `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

Three phases — gate Present? docs model first (work split item 1), then promote propose-and-approve (item 2), then create/routing plus validate dual-read as one verify unit (items 3–4). Split so the Present? contract can verify before stage behaviour; create and validate both need that contract and ship together so dual-read stays consistent.

| Phase | Status | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- |
| **1** | Done | Gate Present? docs model | Medium | automated | — | — |
| **2** | Done | Promote propose-and-approve | High | automated | 1 | — |
| **3** | Done | Create routing and dual-read | High | automated | 2 | — |

## Phase 1 — Gate Present? docs model

**Tracker phase:** n/a

**Goal:** Recommended model describes Present? on the gate and Progress; new folders never write Depth in skill help or README copy.

**Covers:** G2 (no depth contract), G3 (gate present), R3 (no depth write), R4 (gate present)

**Read first:**

- [technical-promotion-contract.logic.md › R3 (no depth write)](./technical-promotion-contract.logic.md#r3-no-depth-write)
- [technical-promotion-contract.logic.md › R4 (gate present)](./technical-promotion-contract.logic.md#r4-gate-present)
- [technical-promotion-contract.spec.md › D1 (gate present)](./technical-promotion-contract.spec.md#d1-gate-present)
- [technical-promotion-contract.spec.md › D2 (drop depth)](./technical-promotion-contract.spec.md#d2-drop-depth)

**Tier:** Medium — SKILL and README are a wide blast radius for agent routing, but the Present? tokens and gate sketch are already decided

**Close:** automated

**Not in this phase:** Propose-then-approve steps in tech-specs (phase 2); create Depth-round removal and lean-packet gate write (phase 3); validate dual-read code (phase 3); stripping Depth from this folder or the corpus (D5 (compat only))

**Deliverables:**

- `skills/spec/SKILL.md` — extend: replace Depth-as-sibling-contract table and help copy with Present? + Progress for new work; gate Role records Present?; keep historical Depth dual-read note only
- `skills/spec/templates/spec-docs-readme.md` — extend: gate row and How to use describe Present? / Progress; no Depth as the recommended sibling contract for new work
- `spec_docs/README.md` — extend: align process copy with the seed Present? model; preserve filled Project conventions

**Approach** (advisory):

1. In SKILL Spec docs / role map and Help, teach Present? on `<slug>.gate.md` and Progress. Drop lite / standard / full as the recommended sibling-shape decision.
2. Add the Present? token set (`yes`, `folded → …`, `not needed`, `pending`) and point authors at the gate, not Design.
3. Keep one short compatibility note: older folders may still carry Depth; stages dual-read when Present? is absent (detail lands in phase 3).
4. Mirror the same model in the README seed and live `spec_docs/README.md`. Do not reset Project conventions answers.

**Do:**

```text
New work → Progress + Present? on gate
Design → no Progress, Depth, Present?, or Doc index
Depth → historical dual-read only (pointer; phase 3 owns behaviour)
```

**Do not:** Restore Design Doc index; rewrite corpus Depth lines; invent sibling roles beyond S2 (tech portfolio).

### Acceptance scenarios

- [x] **A1.1 — Help and README teach Present?, not Depth**
  - Journey: Author creates a lean packet without a Depth round, step 1
  - Check: agent
  - Given SKILL help and README seed / live README after this phase
  - When a maintainer reads how new folders choose sibling shape
  - Then copy names Present? and Progress, and does not tell authors to pick lite / standard / full as the sibling contract

- [x] **A1.2 — Gate Role names Present? tokens**
  - Journey: Author promotes Design to Tech with a proposed Present? matrix, step 4
  - Check: agent
  - Given SKILL gate Role (and README gate path row) after this phase
  - When a maintainer looks up where emit state lives
  - Then Present? on the gate is documented with the allowed tokens, and Design stays free of Progress, Depth, Present?, and Doc index

### Done when

- [x] Tier verify passes (Project conventions in `spec_docs/README.md`)
- [x] Project docs / other markdown updated per Documenting changes (`SKILL.md` help surface, `spec-docs-readme.md`, live `spec_docs/README.md`)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Medium verify (`validate` on this folder) | automated | Close-out command result |
| A1.1–A1.2 | agent | Close-out note + SKILL / README paths |

**Ask-before:** —

### Close-out

- Verified: Medium validate pass after Close-out citation fix (`/bin/sh skills/spec/scripts/validate spec_docs/technical-promotion-contract/`, exit 0, empty stdout). A1.1: Help (`skills/spec/SKILL.md` › Help) and both READMEs name Present? + Progress; How to use / Help forbid lite/standard/full as sibling contract. A1.2: D1 (gate present) gate Role and README gate rows document Present? tokens (`yes` / `folded → …` / `not needed` / `pending`); Design rows keep Progress/Depth/Present?/Doc index off Design.
- Deviations: none
- Follow-ups: Phase 3 still owns Infer/Stage detection Depth routing bullets and create Depth-round removal; Infer table still mentions `as lite|standard|full` for current create-spec until then.
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Promote propose-and-approve

**Tracker phase:** n/a

**Goal:** Design → Tech promote proposes Present? from the emit bar, waits for approve or edit, then writes siblings or folds and updates the gate with Present? and no Depth.

**Covers:** G1 (propose present), G3 (gate present), R1 (propose present), R2 (approve then emit), R4 (gate present), R7 (proposal quality)

**Read first:**

- [technical-promotion-contract.logic.md › R1 (propose present)](./technical-promotion-contract.logic.md#r1-propose-present)
- [technical-promotion-contract.logic.md › R2 (approve then emit)](./technical-promotion-contract.logic.md#r2-approve-then-emit)
- [technical-promotion-contract.logic.md › R4 (gate present)](./technical-promotion-contract.logic.md#r4-gate-present)
- [technical-promotion-contract.logic.md › R7 (proposal quality)](./technical-promotion-contract.logic.md#r7-proposal-quality)
- [technical-promotion-contract.logic.md › Promote with propose-then-approve Present?](./technical-promotion-contract.logic.md#promote-with-propose-then-approve-present)
- [technical-promotion-contract.spec.md › D4 (propose approve)](./technical-promotion-contract.spec.md#d4-propose-approve)

**Tier:** High — new multi-step promote contract other stages rely on; ordering and proposal quality mistakes pass string checks

**Close:** automated

**Not in this phase:** Create Depth-round removal (phase 3); plan/implement Depth precondition rewrite beyond what promote needs; validate script changes (phase 3); corpus Depth strip

**Deliverables:**

- `skills/spec/stages/tech-specs.md` — extend: replace Depth-gated emit paths with propose Present? → approve/edit → emit; remove D14 (omit present until s4); Update folder gate writes Present? table and MUST NOT write Depth on new gates

**Approach** (advisory):

1. Keep the existing sibling emit bar as analysis input. Add an explicit propose step before any sibling write.
2. Chat proposal lists logic, contracts, and UI with a concrete Present? value and which emit-bar clause applied (R7 (proposal quality)).
3. Stop until the author approves or edits rows. Reject blank Present? questionnaires and lite / standard / full as the sibling pick.
4. After settlement, emit / fold / skip exactly per rows. Create or update the gate with Progress tech, Present? table, and no Depth. Remove D14 (omit present until s4) wording.
5. Historical Doc index Present? updates on older Design stay as today; never invent Present? on lean Design.

**Do:**

```text
Analyse → propose rows + reasons → wait → write → gate Present? (no Depth)
```

**Do not:** Silent emit; blank Present? form; Depth as sibling-shape ask; Present? on Design.

### Acceptance scenarios

- [x] **A2.1 — Promote proposes Present? with reasons**
  - Journey: Author promotes Design to Tech with a proposed Present? matrix, steps 1–2
  - Check: agent
  - Given `skills/spec/stages/tech-specs.md` after this phase
  - When an author asks to promote to tech specs
  - Then the stage requires analysis against the emit bar and a concrete Present? proposal with a short reason per row before any write

- [x] **A2.2 — Author approves or edits, then emit runs**
  - Journey: Author promotes Design to Tech with a proposed Present? matrix, steps 3–4
  - Check: agent
  - Given the same stage after this phase
  - When the author approves or edits proposed rows
  - Then the stage waits for that confirmation, writes per settled rows, updates the gate with Present? and Progress tech, and does not write Depth or put Present? on Design

- [x] **A2.3 — No blank Present? form and no Depth sibling pick**
  - Journey: Author promotes Design to Tech with a proposed Present? matrix, step 3
  - Check: agent
  - Given the same stage after this phase
  - When promote UX is read for author choices
  - Then blank Present? questionnaires and lite / standard / full as the sibling-shape decision are forbidden

### Done when

- [x] Tier verify passes (Project conventions in `spec_docs/README.md`)
- [x] D14 (omit present until s4) wording is gone from tech-specs; gate update writes Present?

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| High verify (`validate` on this folder) | automated | Close-out command result |
| A2.1–A2.3 | agent | Close-out note + tech-specs path |

**Ask-before:** —

### Close-out

- Verified: High validate pass (`/bin/sh skills/spec/scripts/validate spec_docs/technical-promotion-contract/`, exit 0, empty stdout). Approach: Analyse → propose Present? rows + emit-bar reasons → wait for approve/edit → write siblings/folds → gate Present? + Progress tech, no Depth (deciding factor: no write before approve; R7 (proposal quality) reasons required). A2.1: Propose Present? requires emit-bar analysis and a reason per logic/contracts/UI row before any write (`skills/spec/stages/tech-specs.md` › Propose Present?). A2.2: Wait for approve or edit then Emit/fold/skip; Update folder gate writes Present? table + Progress tech, MUST NOT write Depth on new gates, MUST NOT put Present? on Design. A2.3: Blank Present? questionnaires and lite/standard/full as sibling-shape pick are forbidden (Propose Present? + Wait). Failure modes covered: blank form → restate proposal; Depth ask → return to Present? proposal; Present? on Design → rejected (gate only). D14 (omit present until s4) wording removed.
- Deviations: none
- Follow-ups: Phase 3 still owns create Depth-round removal, plan/implement Depth precondition rewrite, validate Present? accept + historical Depth dual-read paths, and SKILL Infer/Stage detection Depth bullets.
- Blocked: —
- Ran while awaiting: —

## Phase 3 — Create routing and dual-read

**Tracker phase:** n/a

**Goal:** Create, plan, stage detection, and implement follow Approach A without a Depth round; validate accepts gate Present?; historical Depth still dual-reads when Present? is absent.

**Covers:** G2 (no depth contract), G3 (gate present), R3 (no depth write), R5 (lean packet), R6 (depth dual-read)

**Read first:**

- [technical-promotion-contract.logic.md › R3 (no depth write)](./technical-promotion-contract.logic.md#r3-no-depth-write)
- [technical-promotion-contract.logic.md › R5 (lean packet)](./technical-promotion-contract.logic.md#r5-lean-packet)
- [technical-promotion-contract.logic.md › R6 (depth dual-read)](./technical-promotion-contract.logic.md#r6-depth-dual-read)
- [technical-promotion-contract.logic.md › Create lean packet without Depth](./technical-promotion-contract.logic.md#create-lean-packet-without-depth)
- [technical-promotion-contract.spec.md › D3 (promote only)](./technical-promotion-contract.spec.md#d3-promote-only)
- [technical-promotion-contract.spec.md › D5 (compat only)](./technical-promotion-contract.spec.md#d5-compat-only)

**Tier:** High — create / plan / stage detection / validate interact; dual-read mistakes break older folders without failing a single local edit

**Close:** automated

**Not in this phase:** Propose-then-approve chat shape (phase 2); rewriting historical folders to strip Depth; S5 (tech flow) through S9 (lean handoff)

**Deliverables:**

- `skills/spec/stages/create-spec.md` — extend: remove Depth round; Approach A lean packet without Depth enum; when the gate first appears, write Present? folded / not needed (and plan as appropriate); MUST NOT write Depth
- `skills/spec/stages/plan.md` — extend: preconditions and gate create use Present? / Progress, not Depth as sibling contract for new folders; dual-read historical Depth when Present? absent
- `skills/spec/stages/implement.md` — extend: gate / Progress copy without Depth as the recommended model; keep dual-read where Depth still appears
- `skills/spec/SKILL.md` — extend: Stage detection matches Present? / Progress for new work; dual-read Depth only when Present? missing (finish any phase-1 leftover routing bullets)
- `skills/spec/scripts/validate` — extend: accept gate Present?; keep historical Depth and Progress-on-Design compatibility; do not require corpus Depth strip

**Approach** (advisory):

1. Delete the create Depth round ask (and explicit `as lite|standard|full` as Depth persistence). Lean packet criteria stay Present?-shaped: all tech folded or not needed plus thin plan in-session.
2. When that gate first appears, record Present? for logic / contracts / UI (and plan when appropriate). Never write Depth on new gates.
3. Plan and implement stop branching new-folder sibling shape on Depth. Prefer Progress and Present?.
4. Stage detection: new folders use Present? + Progress; when Present? is absent, dual-read historical Depth (R6 (depth dual-read)).
5. Validate: allow Present? on gates; keep accepting older Depth / Progress-on-Design paths; do not rewrite corpus files in this phase.

**Do:**

```text
Create → no Depth ask → lean packet via Present?
Old folder, no Present? → dual-read Depth
Validate → Present? OK; historical Depth OK; no corpus strip
```

**Do not:** Shadow Depth ask under another name; ignore older Depth; bulk-strip Depth in-repo.

### Acceptance scenarios

- [x] **A3.1 — Create has no Depth round**
  - Journey: Author creates a lean packet without a Depth round, steps 1–2
  - Check: agent
  - Given create-spec and Stage detection after this phase
  - When an author creates a small feature where tech folds or is not needed
  - Then create does not ask lite / standard / full, and the lean packet path does not require a Depth pick

- [x] **A3.2 — Lean gate records Present?, not Depth**
  - Journey: Author creates a lean packet without a Depth round, step 3
  - Check: agent
  - Given create-spec / plan gate-create instructions after this phase
  - When the gate first appears for that lean packet
  - Then Present? records folded / not needed (and plan as appropriate), and no Depth line is written

- [x] **A3.3 — Historical Depth dual-reads without corpus rewrite**
  - Journey: Maintainer leaves an older Depth folder alone, steps 1–3
  - Check: agent
  - Given SKILL Stage detection, plan/implement dual-read notes, and validate after this phase
  - When Present? is absent and Depth is still on an older folder
  - Then stages dual-read Depth, validate still accepts that shape, and this child does not strip Depth from the corpus

### Done when

- [x] Tier verify passes (Project conventions in `spec_docs/README.md`)
- [x] Create Depth round is gone; validate accepts a gate Present? fixture shape without rejecting historical Depth paths
- [x] Project docs / other markdown updated per Documenting changes if SKILL Stage detection copy still needed a phase-3 pass

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| High verify (`validate` on this folder) | automated | Close-out command result |
| A3.1–A3.3 | agent | Close-out note + create / SKILL / validate paths |

**Ask-before:** —

### Close-out

- Verified: High validate pass (`/bin/sh skills/spec/scripts/validate spec_docs/technical-promotion-contract/`, exit 0, empty stdout). Fixture Present? gate accepted (`skills/spec/scripts/fixtures/present-gate-ok/`, exit 0). Historical Depth gate accepted (`skills/spec/scripts/fixtures/historical-depth-ok/`, exit 0). Bad Present? token rejected (exit 1). This folder’s gate still has `**Depth:** standard` (not stripped). A3.1: `skills/spec/stages/create-spec.md` removes Depth round; Packet path forbids lite/standard/full; Infer drops `as lite|standard|full` Depth persistence (`skills/spec/SKILL.md`). A3.2: lean-packet gate write records Present? folded/not needed (+ plan) and MUST NOT write Depth (`create-spec.md` › Lean packet; `plan.md` › Progress home). A3.3: Stage detection / plan / implement dual-read Depth when Present? absent; validate accepts historical Depth; no corpus strip.
- Deviations: —
- Follow-ups: —
- Blocked:
- Ran while awaiting: —

## Risks

- **Shadow Depth ask.** Create rewrite can leave a size ask that recreates Depth. Mitigation: phase 3 Done when requires the Depth round section gone; A3.1 checks Approach A only.
- **Weak Present? proposals.** Promote without emit-bar reasons forces authors to rebuild the matrix. Mitigation: R7 (proposal quality) and A2.1 require a reason per row.
