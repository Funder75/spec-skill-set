# Per-file plan handoff — implementation plan

Phases for [per-file-plan-handoff.spec.md](./per-file-plan-handoff.spec.md).

Per-phase Status lives on [per-file-plan-handoff.gate.md](./per-file-plan-handoff.gate.md) (`phase_status`). Values: `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

| Phase | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ---- | ----- | ---------- | --------------- |
| **1** | Per-file Approach contract | Medium | automated | — | — |
| **2** | Dispatch ranges and JIT | Medium | automated | 1 | — |

## Phase 1 — Per-file Approach contract

**Tracker phase:** n/a

**Goal:** Plan authors must group Approach by touched file with one-line rule reminders, while Deliverables stays the binding path list.

**Covers:** G1 (per file approach), R1 (deliverables stay binding), R2 (per file approach), R6 (cite once reminders), D1 (keep deliverables binding)

**Read first:**

- [per-file-plan-handoff.logic.md › R1 (deliverables stay binding)](./per-file-plan-handoff.logic.md#r1-deliverables-stay-binding)
- [per-file-plan-handoff.logic.md › R2 (per file approach)](./per-file-plan-handoff.logic.md#r2-per-file-approach)
- [per-file-plan-handoff.logic.md › R6 (cite once reminders)](./per-file-plan-handoff.logic.md#r6-cite-once-reminders)
- [per-file-plan-handoff.spec.md › Technical notes › Contracts](./per-file-plan-handoff.spec.md#contracts) (fold only; no field change in this phase)

**Tier:** Medium — wording must stay consistent across plan contract, template, design-quality, and cite-once style without inventing a second doctrine

**Close:** automated

**Not in this phase:** Phase brief line-range cites, JIT context block, Linear Tracker Phase exclusions, project README handoff wording, SKILL implement read-set line-range note

**Deliverables:**

- `skills/spec/stages/plan.md` — extend: Approach contract requires per-file blocks, symbol intent, and one-line rule ID citations
- `skills/spec/templates/implementation-plan.md` — extend: Approach author comment and seed shape for per-file blocks with rule reminders
- `skills/spec/design-quality.md` — extend: Approach good/bad examples for per-file intent and rule reminders under the Superpowers ceiling
- `skills/spec/writing-style.md` — extend: Cite-once clarifies one-line Approach rule reminders vs full rule paste
- `skills/spec/analysis-checklist.md` — extend: Doc restatement treats pasted full rule blocks in the plan as a defect

**Approach** (advisory):

1. **`skills/spec/stages/plan.md` › Approach contract** — Keep Deliverables vs Approach split (R1 (deliverables stay binding)). Require ordered steps grouped by touched file; each block names symbol or behaviour intent plus one-line reminders with full ID citations (R2 (per file approach)). Keep sketches at about five to fifteen lines; forbid pasteable full modules.
2. **`skills/spec/templates/implementation-plan.md` › Approach** — Update the Approach HTML comment and any seed wording so authors see per-file blocks and rule-reminder guidance. Do not move symbol intent into Deliverables comments.
3. **`skills/spec/design-quality.md` › Approach (guiding vs pasteable)** — Add good/bad rows: path-only steps without intent or reminders (bad); per-file block with intent + ID cite + short sketch when needed (good); full module paste (bad).
4. **`skills/spec/writing-style.md` › Cite-once** — State that one-line Approach reminders cite the owning ID and must not re-author the full rule body (R6 (cite once reminders)).
5. **`skills/spec/analysis-checklist.md` › Doc restatement** — Align the audit check so a plan that pastes full rule sections fails restatement, while one-line ID reminders pass.

### Acceptance scenarios

- [x] **A1.1 — Deliverables stay one-line paths**
  - Journey: Author writes a multi-file implementation plan, step 1
  - Check: agent
  - Given the Approach contract and template Deliverables guidance after this phase
  - When an author lists changed paths
  - Then Deliverables stays a short binding extend/new/remove list with no symbol intent or rule sketches inside it

- [x] **A1.2 — Approach groups by touched file with reminders**
  - Journey: Author writes a multi-file implementation plan, step 2
  - Check: agent
  - Given the Approach contract, template Approach seed, and design-quality examples after this phase
  - When an author writes Approach for a multi-file phase
  - Then steps are ordered by touched file, each naming concrete intent and one-line full-ID rule reminders

- [x] **A1.3 — Short sketches only; no full modules**
  - Journey: Author writes a multi-file implementation plan, step 3
  - Check: agent
  - Given the Superpowers ceiling language in plan.md and design-quality after this phase
  - When shape would otherwise be ambiguous
  - Then guidance allows about five-to-fifteen-line sketches and forbids pasteable full modules

- [x] **A1.4 — Full rule paste is a restatement defect**
  - Journey: Author writes a multi-file implementation plan, step 4
  - Check: agent
  - Given writing-style Cite-once and analysis-checklist Doc restatement after this phase
  - When a reviewer or audit checks a plan that pasted a full rule body into Approach
  - Then that paste is treated as a restatement defect; one-line ID reminders are not

### Done when

- [x] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/per-file-plan-handoff/`)
- [x] Approach contract, template Approach guidance, design-quality Approach examples, Cite-once, and Doc restatement all require per-file blocks with ID reminders and forbid Deliverables/rule-body dumps

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low/Medium verify (validate) | automated | Close-out command result |
| A1.1–A1.4 | agent | Close-out note + path refs to updated sections |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate spec_docs/per-file-plan-handoff/` exit 0 (no output). A1.1 — `skills/spec/stages/plan.md` › Approach contract + packet Deliverables row; `skills/spec/templates/implementation-plan.md` › Deliverables comment (path-only). A1.2 — same plan.md Approach MUST bullets; template Approach seed per-file blocks; `skills/spec/design-quality.md` › Approach good/bad per-file + intent + ID cite. A1.3 — plan.md Approach MUST/MUST NOT Superpowers ceiling; design-quality Approach pasteable-full-module bad row. A1.4 — `skills/spec/writing-style.md` › Cite-once Plan Approach reminders; `skills/spec/analysis-checklist.md` › Doc restatement full-rule paste vs one-line ID.
- Deviations: —
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Dispatch ranges and JIT

**Tracker phase:** n/a

**Goal:** Serial dispatch briefs cite exact line ranges and carry bounded chat-only JIT context, while Linear Tracker Phase bodies stay pointer-only.

**Covers:** G2 (line range cites), G3 (jit brief context), R3 (line range cites), R4 (chat only jit), R5 (linear pointer only), D2 (chat only jit)

**Read first:**

- [per-file-plan-handoff.logic.md › R3 (line range cites)](./per-file-plan-handoff.logic.md#r3-line-range-cites)
- [per-file-plan-handoff.logic.md › R4 (chat only jit)](./per-file-plan-handoff.logic.md#r4-chat-only-jit)
- [per-file-plan-handoff.logic.md › R5 (linear pointer only)](./per-file-plan-handoff.logic.md#r5-linear-pointer-only)
- [per-file-plan-handoff.logic.md › Serial phase dispatch with JIT brief](./per-file-plan-handoff.logic.md#serial-phase-dispatch-with-jit-brief)
- [per-file-plan-handoff.spec.md › Technical notes › Contracts](./per-file-plan-handoff.spec.md#contracts)

**Tier:** Medium — Phase brief field list, SKILL read set, and Linear exclusion must stay aligned with R3 (line range cites), R4 (chat only jit), R5 (linear pointer only), and the contracts fold

**Close:** automated

**Not in this phase:** Per-file Approach contract text already landed in phase 1; validator fence-size checks; progressive wave detailing (D4 (defer wave detailing))

**Deliverables:**

- `skills/spec/stages/implement.md` — extend: Phase brief adds line-range cites and bounded JIT context block; heading fallback on drift; no on-disk brief file
- `skills/spec/SKILL.md` — extend: implement read-set notes line-range scoped reads during implement
- `skills/spec/stages/linear-sync/tracker-phases.md` — extend: Tracker Phase body explicitly excludes ephemeral JIT and prior-phase deviations
- `README.md` — extend: plan handoff / Approach wording when behaviour description changes (Documenting changes › Project docs)
- `spec_docs/README.md` — extend: plan packet / implement behaviour wording if status or handoff prose changes (Documenting changes › Other markdown)
- `skills/spec/templates/spec-docs-readme.md` — extend: mirror tree README plan-role wording when that prose changes (Documenting changes › Other markdown)

**Approach** (advisory):

1. **`skills/spec/stages/implement.md` › Phase brief** — Before the field table (or as new rows/sections), require the parent to resolve inclusive start/end lines for the active phase packet and each linked Read first section when known (R3 (line range cites); see Contracts › Line-range cite). Keep path + heading when ranges cannot be resolved. Add a JIT context block: short Read-first reminder bullets with full IDs, plus relevant prior Close-out deviations only; about five to eight bullets total; MUST NOT write a durable brief file (R4 (chat only jit); see Contracts › JIT context block).
2. **Worker read scope** — In the same Phase brief section (and SKILL implement read-set), state that dispatched workers read only cited ranges, falling back to heading lookup when a range has shifted.
3. **`skills/spec/SKILL.md` › Read only what this turn needs / implement** — Note that during implement, preferred reads are line-range scoped when the brief supplies ranges; do not require loading whole plans or unrelated tech docs.
4. **`skills/spec/stages/linear-sync/tracker-phases.md` › Tracker Phase body** — Keep pointer parity with the Phase brief field list for durable fields. Explicitly MUST NOT include ephemeral JIT context or prior-phase Close-out deviations (R5 (linear pointer only)).
5. **Docs (Documenting changes)** — Refresh `README.md`, `spec_docs/README.md`, and `skills/spec/templates/spec-docs-readme.md` only where plan handoff or implement brief behaviour is described, so they match the new Approach / brief rules without restating full doctrine.

### Acceptance scenarios

- [x] **A2.1 — Brief carries line-range cites**
  - Journey: Orchestrator dispatches and executes a phase under serial implementation, step 1–2
  - Check: agent
  - Given Phase brief guidance after this phase
  - When the parent prepares a serial dispatch brief
  - Then the brief includes path, heading, and start/end lines when boundaries are known for the active phase and linked Read first sections

- [x] **A2.2 — Worker reads cited ranges only**
  - Journey: Orchestrator dispatches and executes a phase under serial implementation, step 3
  - Check: agent
  - Given implement Phase brief and SKILL read-set after this phase
  - When a worker receives the brief
  - Then guidance requires reading only cited ranges (heading fallback on drift), not whole unrelated plan or tech files

- [x] **A2.3 — JIT block is bounded and chat-only**
  - Journey: Orchestrator dispatches and executes a phase under serial implementation, step 2
  - Check: agent
  - Given Phase brief JIT rules after this phase
  - When the parent compiles JIT context
  - Then the block is short Read-first reminders plus relevant prior deviations, with no durable brief file under the spec folder

- [x] **A2.4 — Linear stays pointer-only**
  - Journey: Orchestrator dispatches and executes a phase under serial implementation, step 4
  - Check: agent
  - Given tracker-phases Tracker Phase body after this phase
  - When Linear sync builds a Tracker Phase description
  - Then the body omits ephemeral JIT context and prior-phase Close-out deviations

### Done when

- [x] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/per-file-plan-handoff/`)
- [x] Phase brief documents line-range cites, heading fallback, and bounded chat-only JIT; SKILL notes range-scoped implement reads
- [x] Tracker Phase body excludes JIT and prior deviations while keeping pointer field parity
- [x] Project docs / code docs updated per Documenting changes (README.md, spec_docs/README.md, templates/spec-docs-readme.md as touched)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low/Medium verify (validate) | automated | Close-out command result |
| A2.1–A2.4 | agent | Close-out note + path refs to updated sections |
| Documenting changes | agent | Close-out note naming which README paths changed or why unchanged |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate spec_docs/per-file-plan-handoff/` exit 0 (no output). A2.1 — `skills/spec/stages/implement.md` › Phase brief Line-range cites + field table ranges. A2.2 — same Phase brief worker read scope; `skills/spec/SKILL.md` › Read only what this turn needs (line-range scoped implement reads). A2.3 — implement.md › JIT context (R4 (chat only jit)); no durable brief file. A2.4 — `skills/spec/stages/linear-sync/tracker-phases.md` › Tracker Phase body + MUST NOT (R5 (linear pointer only)). Documenting changes — updated `README.md`, `spec_docs/README.md`, `skills/spec/templates/spec-docs-readme.md` for per-file Approach / brief / pointer-only Linear wording.
- Deviations: —
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —
