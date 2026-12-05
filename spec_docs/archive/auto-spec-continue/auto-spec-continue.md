---
kind: feature
epic: n/a
depends_on: n/a
work_item: n/a
tracker_spec_url: n/a
progress: archived
tech: emitted
schema_version: 2
---

# Auto-continue until ready to implement

- **Design:** [auto-spec-continue.design.md](./auto-spec-continue.design.md)
- **Tech:** [auto-spec-continue.tech.md](./auto-spec-continue.tech.md)

## Source

> From `spec_docs/todos.md` line: “Vibe-coders delight: Make it possible to automate spec creation all the way until ready for implementation - also option in full spec review. Only stop if there are open questions or other needs that requires human interaction. Should use agent coordinator and sub agents.” Chat settled approach A (parent coordinator), session-only opt-in, any open question stops, careful design asks, and out-of-scope set A (no auto-implement / archive / surprise SCM; audit offer only). Design shape approved 2026-12-05. Open questions settled in chat as D7 (cold-reader ask-person stops), D8 (audit withholds when questions remain), and D9 (critical continue anyway).

# Implementation plan

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Session opt-in and stage chaining | Done | Medium | automated | — | — | n/a |
| 2 | Audit auto-continue offer | Done | Low | automated | 1 | — | n/a |

## Phase 1 — Session opt-in and stage chaining

**Goal:** Session auto-continue can arm for one run, halt on open questions or cold-reader ask-person findings, and chain create → tech → implementation phases until ready to implement — without soft continue or propose-approve waits.

**Covers:**

- G1 (session opt-in)
- G2 (resume anywhere)
- G3 (open questions stop)
- G4 (careful design asks)
- G5 (coordinator shape)
- Shared, Shared/R1 (session only), Shared/R2 (open questions halt), Shared/R3 (parent coordinator)
- SL1 (session opt-in), SL1/R1 (create fixed choice), SL1/R2 (careful asks), SL1/R3 (clear wording elsewhere), SL1/R4 (design approve skip)
- SL2 (stage chaining), SL2/R1 (resume and chain), SL2/R2 (promote waits are soft), SL2/R3 (pipeline exception)

**Read first:**

- [auto-spec-continue.tech.md › Shared](./auto-spec-continue.tech.md#shared)
- [auto-spec-continue.tech.md › SL1 (session opt-in)](./auto-spec-continue.tech.md#sl1-session-opt-in)
- [auto-spec-continue.tech.md › SL2 (stage chaining)](./auto-spec-continue.tech.md#sl2-stage-chaining)

**Tier reason:** Medium — many interacting stop and skip rules across create, next, and promote

**Not in this phase:** Audit offer wording (SL3 (audit offer)); implement or archive under this mode

### Test plan

n/a — prose-only skill and template edits; no executable Lands in behaviour

### Acceptance scenarios

- [x] **A1.1 — Create Fixed-choice offered**
  - Journey: Fast path from create, step 1
  - Check: agent
  - Given ordinary create or create-spec-for with no prior opt-in wording in this run
  - When create reaches the Session auto-continue Fixed-choice moment
  - Then the parent offers keep-going vs interactive, with interactive recommended

- [x] **A1.2 — Interactive finishes without chaining**
  - Journey: Fast path from create, step 2
  - Check: agent
  - Given the author picks interactive
  - When create finishes
  - Then Design + starter root exist and no tech or phases chain runs

- [x] **A1.3 — Careful asks then write under opt-in**
  - Journey: Fast path from create, step 3
  - Check: agent
  - Given auto-continue is on for this run
  - When create settles clarifying asks and writes
  - Then Design + starter root land with no Chat design approval pause and no invented filler questions

- [x] **A1.4 — Soft waits skipped while chaining**
  - Journey: Fast path from create, step 4
  - Check: agent
  - Given mode is on and no open questions remain
  - When tech promote and phase promote run in this run
  - Then soft `/spec next` continues and propose-approve waits are skipped; docs are written

- [x] **A1.5 — Stops ready to implement**
  - Journey: Fast path from create, step 5
  - Check: agent
  - Given the folder reaches `progress: plan` with Phases present
  - When the chain finishes
  - Then the parent reports ready to implement and does not start implement or archive

- [x] **A1.6 — Open questions halt the chain**
  - Journey: Resume mid-pipeline, step 2
  - Check: agent
  - Given mode is on and any concrete `Qn (short name)` remains
  - When the parent would chain or soft-promote
  - Then it lists each question and does not promote or chain further

- [x] **A1.7 — Resume from current Progress**
  - Journey: Resume mid-pipeline, step 3
  - Check: agent
  - Given mode is on, Progress is mid-pipeline, and no open questions remain
  - When the author opts in on next or promote
  - Then the parent chains only the remaining legal pre-implement stages, then reports ready to implement and does not start implement or archive

- [x] **A1.8 — Clear wording arms without a second ask**
  - Journey: Fast path from create, Goes wrong (already opted in)
  - Check: agent
  - Given the opening message already said auto-continue unambiguously
  - When create runs
  - Then Fixed-choice is not asked again and mode is on for this run

- [x] **A1.9 — Cold-reader ask-person findings halt**
  - Journey: —
  - Check: agent
  - Given mode is on and a promote cold-reader leaves an ask-person finding
  - When triage finishes
  - Then the parent lists the items and does not keep chaining

- [x] **A1.10 — Cancel clears; resolve does not re-arm**
  - Journey: —
  - Check: agent
  - Given mode was on and the author said stop or pause auto-continue, or a G3 (open questions stop) halt listed questions that were later resolved
  - When the run continues
  - Then mode stays off until the author opts in again

- [x] **A1.11 — create epic does not offer**
  - Journey: —
  - Check: agent
  - Given `create epic`
  - When create runs
  - Then no Session auto-continue Fixed-choice appears

- [x] **A1.12 — Hard human need stops the chain**
  - Journey: Fast path from create, Goes wrong
  - Check: agent
  - Given mode is on
  - When a hard human need appears mid-chain (missing conventions that block writing, unlock-vs-deviate conflict, surprise SCM ask, or similar)
  - Then the parent stops and asks; it does not soft-skip or keep chaining

- [x] **A1.13 — Already ready does not chain**
  - Journey: —
  - Check: agent
  - Given mode arms and the folder is already ready to implement
  - When the parent would otherwise chain
  - Then it reports ready to implement and does not chain, implement, or archive

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/auto-spec-continue/` exits 0
- [x] Lands in lines for Shared, SL1 (session opt-in), and SL2 (stage chaining) are updated in the skill tree
- [x] `skills/spec/SKILL.md` Fixed-choice asks list includes create auto-continue
- [x] `spec_docs/README.md` and `skills/spec/templates/spec-docs-readme.md` lifecycle prose stay aligned with chain stop wording (Documenting changes)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1–A1.13 | agent | Close-out cites paths or excerpts proving each scenario |
| validate | automated | validate exit 0 |
| Documenting changes | agent | Close-out cites README / template diffs when chain wording changed |

**Ask-before:** —

### Close-out

- Verified: validate exit 0. Shared, SL1 (session opt-in), and SL2 (stage chaining) Lands in updated. Fixed-choice moments list includes create session auto-continue. README + template lifecycle aligned. A1.1–A1.13 agent-evidence cites below.
  - **A1.1** `stages/create-spec.md` › Chat design approval › Session auto-continue Fixed-choice — ordinary create / create-spec-for MUST offer keep-going vs Interactive (Recommended).
  - **A1.2** same Fixed-choice — Interactive finishes create as today and does not chain; Write › Ordinary create interactive path “that turn then stops”.
  - **A1.3** Clarify › Session auto-continue (careful asks) + Chat design approval › Session auto-continue (design approve skip) — write without Chat design approval pause; no filler questions.
  - **A1.4** SKILL.md › Stage detection › Session auto-continue (skip soft next continue when no Qs); tech-specs.md / plan.md › Wait › Session auto-continue (opt-in settles propose-approve).
  - **A1.5** Stage detection › Session auto-continue — ready to implement stop; MUST NOT implement or archive; Bounds › No auto pipeline same stop.
  - **A1.6** Stage detection › Session auto-continue (open-questions scan) — list Qs; MUST NOT soft-promote-confirm past or chain; tech-specs/plan Wait bullets match.
  - **A1.7** Stage detection › Session auto-continue — chain remaining legal pre-implement stages from current Progress; Infer next/promote clear-wording arm.
  - **A1.8** Infer › Session auto-continue (clear wording) + create Fixed-choice “When already armed… MUST NOT ask again”.
  - **A1.9** SKILL.md › Subagents only — ask-person leftovers halt like open questions; tech-specs/plan Wait bullets restate triage halt.
  - **A1.10** Bounds › No auto pipeline — cancel clears mode; resolve-Qs MUST NOT re-arm.
  - **A1.11** create-spec Chat design approval — `create epic` MUST NOT offer Fixed-choice; Fixed-choice moments list says not create epic.
  - **A1.12** Bounds › No auto pipeline + tech-specs/plan Wait — hard human needs still stop the chain.
  - **A1.13** Stage detection › Session auto-continue — already ready → report and MUST NOT chain/implement/archive.
  - **Documenting changes:** `spec_docs/README.md` and `skills/spec/templates/spec-docs-readme.md` Folder lifecycle + How to use — soft-wait skip; hard-stop on open questions, ask-person, hard human needs; stop at ready to implement without implement/archive.
- Deviations: none
- Follow-ups: Phase 2 — Audit auto-continue offer (SL3 (audit offer))
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Audit auto-continue offer

**Goal:** Full audit on a pre-implement folder can offer session auto-continue (withhold when questions remain; Critical needs continue-anyway), and on accept the parent chains under the same runway rules.

**Covers:**

- G6 (audit offer)
- SL3 (audit offer), SL3/R1 (offer after report), SL3/R2 (critical findings)

**Read first:**

- [auto-spec-continue.tech.md › Shared](./auto-spec-continue.tech.md#shared)
- [auto-spec-continue.tech.md › SL2 (stage chaining)](./auto-spec-continue.tech.md#sl2-stage-chaining)
- [auto-spec-continue.tech.md › SL3 (audit offer)](./auto-spec-continue.tech.md#sl3-audit-offer)

**Tier reason:** Low — second instance of opt-in and chain handoff on the audit surface

**Not in this phase:** Create Fixed-choice or promote wait edits already owned by phase 1; turning audit into a write stage

### Test plan

n/a — prose-only skill edits; no executable Lands in behaviour

### Acceptance scenarios

- [x] **A2.1 — Offer when advanceable and no questions**
  - Journey: Audit offers auto-continue, step 2
  - Check: agent
  - Given a full audit on a pre-implement folder that can still advance, with no open questions and no Critical findings
  - When the Recommended next step runs
  - Then session auto-continue is offered after the read-only report

- [x] **A2.2 — Withhold when open questions remain**
  - Journey: Audit offers auto-continue, step 2
  - Check: agent
  - Given any concrete open question remains at audit time
  - When the Recommended next step runs
  - Then the auto-continue offer is withheld; the report still lands in chat

- [x] **A2.3 — Accept arms and chains**
  - Journey: Audit offers auto-continue, step 3
  - Check: agent
  - Given the author accepts the offer
  - When the parent continues
  - Then mode is on and chaining follows SL2 (stage chaining) from current Progress

- [x] **A2.4 — Decline writes nothing beyond the report**
  - Journey: Audit offers auto-continue, step 4
  - Check: agent
  - Given the author declines (or the offer was withheld)
  - When audit finishes
  - Then no folder writes happen beyond the chat report

- [x] **A2.5 — Critical needs continue anyway**
  - Journey: Audit offers auto-continue, Goes wrong
  - Check: agent
  - Given the audit report includes any Critical finding
  - When audit offers a path forward
  - Then the Critical verdict stays visible and auto-continue appears only with an explicit continue-anyway confirm

- [x] **A2.6 — Withhold when already ready to implement**
  - Journey: —
  - Check: agent
  - Given the folder is already ready to implement (or archive-eligible)
  - When the Recommended next step runs
  - Then the auto-continue offer is withheld

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/auto-spec-continue/` exits 0
- [x] Lands in lines for SL3 (audit offer) are updated in `skills/spec/stages/audit.md`
- [x] Lifecycle or Recommended-next prose that mentions the audit offer stays aligned in `spec_docs/README.md` and `skills/spec/templates/spec-docs-readme.md` when those surfaces change (Documenting changes)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A2.1–A2.6 | agent | Close-out cites paths or excerpts proving each scenario |
| validate | automated | validate exit 0 |
| Documenting changes | agent | Close-out cites README / template diffs when audit-offer wording changed |

**Ask-before:** —

### Close-out

- Verified: validate exit 0. SL3 (audit offer) Lands in updated in `stages/audit.md` › Recommended next step › Session auto-continue offer. README + template How to use mention the audit offer. A2.1–A2.6 agent-evidence cites below.
  - **A2.1** `stages/audit.md` › Session auto-continue offer — full pre-implement audit with no Qs and no Critical MAY offer after the report.
  - **A2.2** same — withhold when any concrete `Qn (short name)` remains; report still lands; do not arm.
  - **A2.3** same — on accept / continue anyway, arm mode and chain under Stage detection › Session auto-continue from current Progress.
  - **A2.4** same — on decline or withhold, write nothing beyond the chat report.
  - **A2.5** same — Critical verdict stays visible; offer only with explicit continue-anyway Fixed-choice; no bare continue that hides Critical.
  - **A2.6** same — withhold when already ready to implement or archive-eligible.
  - **Documenting changes:** `spec_docs/README.md` and `skills/spec/templates/spec-docs-readme.md` How to use — audit offer / withhold / continue-anyway sentence aligned. Fixed-choice moments in `SKILL.md` list audit offer + Critical continue-anyway.
- Deviations: none (SKILL.md Fixed-choice moments list also updated so the offer uses Fixed-choice asks — adjacent to SL3 (audit offer) offer surface, not a second Lands in contract).
- Follow-ups:
- Blocked:
- Ran while awaiting: —

## As built

- Session auto-continue lives in `skills/spec/SKILL.md` (Bounds, Stage detection, Infer clear wording, Fixed-choice moments, Subagents coordinator) plus create Fixed-choice / careful asks / design-approve skip, tech and plan Wait bullets, and audit › Session auto-continue offer.
- Lifecycle and How to use prose in `spec_docs/README.md` and `skills/spec/templates/spec-docs-readme.md` describe skip/stop rules and the audit offer.
- No Deferred phases. No Close-out deviations requiring Follow-ups. Converge vs Lands in: clean.
