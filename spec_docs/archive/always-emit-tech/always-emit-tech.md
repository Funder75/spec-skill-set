---
kind: feature
epic: n/a
depends_on: n/a
work_item: n/a
tracker_spec_url: n/a
progress: archived
tech: emitted
---

# Always emit tech

- **Design:** [always-emit-tech.design.md](./always-emit-tech.design.md)
- **Tech:** [always-emit-tech.tech.md](./always-emit-tech.tech.md)

## Source

> Findings in `spec_docs/todos.md` (tech versus plan structure) plus the decision to drop skip-tech. The technical spec already carries landing paths, so the phase packet and the root change table should not restate them.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| `skills/spec/SKILL.md` | Routing | Skip-tech and code scope are part of the lifecycle | Always emit tech; drop the change table |
| `skills/spec/stages/create-spec.md` | Create | Lean packet can skip the technical spec | Design plus starter root only |
| `skills/spec/stages/tech-specs.md` | Promote | Emit bar can skip; paths are advisory | Always write tech; landing lines bind |
| `skills/spec/stages/plan.md` | Phases | Deliverables plus per-file Approach | Execution packet; Approach only when sequencing |
| `skills/spec/stages/implement.md` | Implement | Brief cites Deliverables for paths | Paths come from landing lines |
| `skills/spec/stages/linear-sync/` | Tracker | Phase body points at Deliverables | Point at goal and done when; approach when present |
| `skills/spec/templates/root.md` | Root seed | Code scope and Deliverables | Drop both from new packets |
| `skills/spec/templates/tech.md` | Tech seed | Landing lines treated as hints | Landing lines are binding |
| `skills/spec/design-quality.md` | Phase quality | Good examples are per-file lists | Examples match the execution packet |
| `skills/spec/writing-style.md` | Style | Root described with a change table | Match the new root |
| `skills/spec/analysis-checklist.md` | Audit | Checks code scope and deliverables | Check landing lines |
| `skills/spec/scripts/` | Validator | Allows `tech: skipped` and requires code scope | New work must emit tech |
| `spec_docs/README.md` | Tree guide | Documents skip and the change table | Document the new lifecycle |
| `README.md` | Project guide | Describes lean skip and deliverables | Same contract as the skill |

## Phases

Three phases, so the write path, the packet contract, and the compatibility checks can be reviewed apart.

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Always write tech | Done | Medium | automated | — | — | n/a |
| 2 | Execution packet | Done | High | automated | 1 | — | n/a |
| 3 | Checks and guides | Done | Medium | automated | 2 | — | n/a |

## Phase 1 — Always write tech

**In short:** Create stops at a design-stage root, and promote always writes the technical spec.

**Goal:** Feature and bugfix create ends on design plus a starter root, and the next promote writes the technical spec.

**Covers:** G1 (always emit tech), G4 (drop code scope), Shared/R1 (tech values), Shared/R3 (read and lookup), SL1 (always write), SL1/R1 (no lean packet), SL1/R2 (promote writes tech), SL1/R3 (skipped is resume)

**Read first:**

- [always-emit-tech.tech.md › Shared / Generalised](./always-emit-tech.tech.md#shared--generalised)
- [always-emit-tech.tech.md › SL1 (always write)](./always-emit-tech.tech.md#sl1-always-write)

**Tier reason:** Medium — named guards on the existing tech state machine

**Not in this phase:** Landing-line binding, the packet file list, the implement brief, the tracker body, audit, the validator fixtures, and the guides.

**Deliverables:**

- `skills/spec/SKILL.md` — extend
- `skills/spec/stages/create-spec.md` — extend
- `skills/spec/stages/explore.md` — extend
- `skills/spec/stages/tech-specs.md` — extend
- `skills/spec/stages/implement.md` — extend
- `skills/spec/stages/plan.md` — extend
- `skills/spec/stages/fill-conventions.md` — extend
- `skills/spec/templates/root.md` — extend
- `skills/spec/writing-style.md` — extend

**Approach** (advisory):

1. **`skills/spec/stages/create-spec.md`** — Remove the lean-packet branch and the create-time "no folder" offer. Ordinary create and create-spec-for write Design plus a starter root at `progress: design` and `tech: pending`, then stop. That turn writes no phases and no technical spec. Investigate still reads the repo and does not write a code-scope table. Touch Packet path, the Lean packet subsection, Write, Chat design approval, Investigate, and Self-review. Reminder: SL1/R1 (no lean packet).
2. **`skills/spec/stages/explore.md`** — In the Workflow outcome table, keep the "no spec needed" outcome. Drop the lean-versus-skip recommendation on the Spec folder row, and drop the hand-off line that says create may still offer no folder. Reminder: SL1/R1 (no lean packet).
3. **`skills/spec/stages/tech-specs.md`** — Promote always writes `<slug>.tech.md` and sets `tech: emitted`. Remove the precondition that a stored skip blocks promote. Do not offer skip. A body that only restates Design is rewritten. One concern stays a short flat document. Delete the skip write in Emit or skip after settlement, Standard skip, Update root, and Stop. When `progress` is already `plan` or later, leave it unchanged. Reminder: SL1/R2 (promote writes tech).
4. **`skills/spec/SKILL.md`** — New writes of root `tech` are `pending` or `emitted`. Stages do not write `skipped`. An epic still has no root and no `tech` key. In Stage detection, `tech: skipped` with no technical spec offers writing that file, and does not start a phase. After the write, set `tech: emitted` and leave `progress` unchanged when it is already `plan` or later. `/spec next` at design offers promote to technical specs and does not offer a skip. Reminder: Shared/R1 (tech values), SL1/R3 (skipped is resume).
5. **`skills/spec/SKILL.md`** — Replace the Code scope section with the read rule. Before the technical spec exists, the agent may read the repo. Convention lookup reads the home tree README, then the root README for empty placeholders. After the technical spec exists, a package-tree README applies to **Lands in** paths under that package. Home stays author-chosen. Reminder: Shared/R3 (read and lookup), G4 (drop code scope).
6. **`skills/spec/stages/create-spec.md`**, **`skills/spec/stages/plan.md`**, **`skills/spec/stages/implement.md`**, **`skills/spec/stages/tech-specs.md`**, **`skills/spec/stages/fill-conventions.md`** — Update each Convention lookup copy to the same read rule. In this phase, `plan.md` and `implement.md` change only that lookup (and implement Preconditions for the stored-skip stop). Leave packet shape and the phase brief for phase 2. Reminder: Shared/R3 (read and lookup).
7. **`skills/spec/stages/implement.md`** — In Preconditions, when `tech` is `skipped` and `<slug>.tech.md` is missing, stop and offer writing the technical spec. Do not start a phase. Reminder: SL1/R3 (skipped is resume).
8. **`skills/spec/templates/root.md`** — Remove `## Code scope` from the starter body and from the comments that require it. Leave the plan-or-later Deliverables block for phase 2. Reminder: G4 (drop code scope).
9. **`skills/spec/writing-style.md`** — The root glance lists Progress, tech, sibling links, Source, and Phases. Reminder: G4 (drop code scope).

### Acceptance scenarios

- [x] **A1.1 — Design approval still precedes the write**
  - Journey: Create any feature or bugfix, step 1
  - Check: agent
  - Given a create ask whose design is not yet approved
  - When the agent is still before Write
  - Then it still waits for that approval, and it no longer pairs the approval with a lean packet that also writes phases

- [x] **A1.2 — Create ends on a pending root**
  - Journey: Create any feature or bugfix, step 2
  - Check: agent
  - Given an ordinary create or create-spec-for
  - When that turn finishes
  - Then the folder has Design and a starter root at `progress: design` and `tech: pending`, with no phases and no technical spec

- [x] **A1.3 — Promote always writes the technical spec**
  - Journey: Create any feature or bugfix, steps 3–4
  - Check: agent
  - Given `progress: design` and `tech: pending` on a feature or bugfix
  - When the author promotes to technical specs
  - Then the stage writes `<slug>.tech.md`, including a short flat file for one concern, sets `tech: emitted`, and does not offer skip

- [x] **A1.4 — A stored skip resumes by writing tech**
  - Journey: Resume a folder that skipped tech, steps 1–3
  - Check: agent
  - Given `tech: skipped` and no `<slug>.tech.md`
  - When the author says next or implement
  - Then the offer is to write the technical spec, and a later write sets `tech: emitted` without moving `progress` backward

- [x] **A1.5 — Explore can still end with no folder**
  - Journey: —
  - Check: agent
  - Given an explore ask that does not need a folder
  - When explore finishes
  - Then it may still conclude that no folder is needed

- [x] **A1.6 — An epic still refuses promote**
  - Journey: —
  - Check: agent
  - Given a folder that has `<slug>.epic.md`
  - When the author promotes to technical specs or says implement
  - Then the stage refuses and does not write a technical spec

- [x] **A1.7 — A restated technical spec is rewritten**
  - Journey: —
  - Check: agent
  - Given a promote whose draft only restates the design
  - When the emit bar runs
  - Then the body is rewritten, and skip is not an outcome

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/always-emit-tech/` exits 0

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1-A1.7 | agent | Close-out quotes the edited section |
| Tier verify | automated | This folder's validate exits 0 |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate spec_docs/always-emit-tech/` exited 0 on 2026-12-04. On 2026-12-04, the three `plan.md` instructions that wrote `tech: skipped` were removed.
  - **A1.1.** `skills/spec/stages/create-spec.md` › Chat design approval — "Approval covers the design. It does not approve phases or a technical spec."
  - **A1.2.** `skills/spec/stages/create-spec.md` › Packet path — "Ordinary create and create-spec-for write Design plus a starter root at `progress: design` and `tech: pending`, then stop."
  - **A1.3.** `skills/spec/stages/tech-specs.md` › Emit bar — "Promote always writes `<slug>.tech.md` and sets `tech: emitted`. Do not offer skip." One concern stays a short flat document.
  - **A1.4.** `skills/spec/SKILL.md` › Stage detection — "`tech: skipped` and `<slug>.tech.md` is missing → next offer: write the technical spec. Do not start a phase." After the write, set `tech: emitted` and leave later `progress` unchanged. Same stop in `skills/spec/stages/implement.md` › Preconditions.
  - **A1.5.** `skills/spec/stages/explore.md` › Workflow — the **No spec needed** outcome still writes nothing, and "Explore may still end on **No spec needed**."
  - **A1.6.** `skills/spec/stages/tech-specs.md` › Preconditions — when `<slug>.epic.md` is present, "Do not write a tech doc." `skills/spec/SKILL.md` › Stage detection refuses promote and implement on an epic.
  - **A1.7.** `skills/spec/stages/tech-specs.md` › Emit bar — "A body that only restates Design is rewritten. Skip is not an outcome."
- Deviations: none
- Follow-ups: none
- Blocked: none
- Ran while awaiting: —

## Phase 2 — Execution packet

**In short:** Landing lines are the file contract, and the phase packet only orders and proves the work.

**Goal:** A new phase cites the technical spec for files and for proof, and the brief and tracker point at that same packet.

**Covers:** G2 (binding landing), G3 (execution packet), G5 (workflow matches), Shared/R2 (one file contract), SL2 (binding landing), SL2/R1 (lines bind), SL2/R2 (sketches bind), SL3 (execution packet), SL3/R1 (drop deliverables), SL3/R2 (approach optional), SL3/R3 (read first cites tech), SL3/R4 (docs on done when), SL4 (handoff cites), SL4/R1 (brief paths), SL4/R2 (tracker pointers)

**Read first:**

- [always-emit-tech.tech.md › Shared / Generalised](./always-emit-tech.tech.md#shared--generalised)
- [always-emit-tech.tech.md › SL2 (binding landing)](./always-emit-tech.tech.md#sl2-binding-landing)
- [always-emit-tech.tech.md › SL3 (execution packet)](./always-emit-tech.tech.md#sl3-execution-packet)
- [always-emit-tech.tech.md › SL4 (handoff cites)](./always-emit-tech.tech.md#sl4-handoff-cites)

**Tier reason:** High — packet and brief are the contract later sessions follow

**Not in this phase:** Create and promote routing from phase 1. Audit, the validator, fixture wording, and the guides (phase 3). Do not strip Deliverables from this folder, from `spec_docs/archive/`, or from fixtures that still parse an old packet.

**Deliverables:**

- `skills/spec/SKILL.md` — extend
- `skills/spec/stages/tech-specs.md` — extend
- `skills/spec/templates/tech.md` — extend
- `skills/spec/templates/root.md` — extend
- `skills/spec/stages/plan.md` — extend
- `skills/spec/design-quality.md` — extend
- `skills/spec/stages/fill-conventions.md` — extend
- `skills/spec/stages/implement.md` — extend
- `skills/spec/stages/linear-sync/tracker-phases.md` — extend

**Approach** (advisory):

1. **`skills/spec/stages/tech-specs.md`** — In Close to the code, each **Lands in** line is binding. A phase that edits a different file records that in Close-out. Reminder: SL2/R1 (lines bind).
2. **`skills/spec/templates/tech.md`** — Delete the seed sentence that calls paths advisory. A sketch next to the type it clarifies is binding shape. Chalk wireframes stay advisory. Reminder: SL2/R2 (sketches bind).
3. **`skills/spec/SKILL.md`** — In the Spec docs binding paragraph, the binding file list is each **Lands in** line. A phase, brief, tracker body, or root section does not add a second file list. An older root may still contain `## Code scope`; that section is not the contract once the technical spec exists. Do not bulk-delete those sections. Reminder: Shared/R2 (one file contract).
4. **`skills/spec/templates/root.md`** — Remove **Deliverables** from the phase packet. The sub-task table has no file-path column; name the sub-task by slice or rule id. Include **Approach** only when this phase needs an order the slice flows do not already give. When present, it orders slices or delivery steps and cites rule ids. It does not list files, symbols, or sketches, and it is not a sentence that only says the flows already decide the order. Reminder: SL3/R1 (drop deliverables), SL3/R2 (approach optional).
5. **`skills/spec/stages/plan.md`** — Match the packet to that seed. **Read first** cites whole slices, or the flat technical spec when there are no slices. Remove the branch that cites Design because `tech` is `skipped`. Keep historical `.logic.md`, `.contracts.md`, and `.ui.md` dual-read until a person converts them. When Documenting changes applies, add a **Done when** line on the phase that changes the surface, with no landing row and no deliverables row. Handoff cites are **Goal** and **Done when**, plus **Approach** only when that heading exists. Reminder: SL3/R3 (read first cites tech), SL3/R4 (docs on done when).
6. **`skills/spec/design-quality.md`** — Point **Concrete paths** and **New files justified** at **Lands in** lines. Replace the Deliverables good/bad examples with landing-line examples. **Approach UI wiring** stays in the tech **UI** subsection. **Slice coverage** no longer passes for skipped tech. Reminder: SL2/R1 (lines bind), SL3/R2 (approach optional).
7. **`skills/spec/stages/fill-conventions.md`** — The documenting-changes why-line matches the Done when rule. A documentation update is a **Done when** line, with no landing row. Reminder: SL3/R4 (docs on done when).
8. **`skills/spec/stages/implement.md`** — The phase brief cites **Goal** and **Done when**. It cites **Approach** only when that heading exists. Drop the required **Deliverables** row. **Scoped paths** are the **Lands in** lines inside the **Read first** range. A resumed `Started` phase inspects the working tree on those paths. Reminder: SL4/R1 (brief paths).
9. **`skills/spec/stages/linear-sync/tracker-phases.md`** — The tracker body cites **Goal** and **Done when**, and **Approach** only when the packet has that heading. It does not cite **Deliverables**. Keep the canon banner and the pointer-only body. Reminder: SL4/R2 (tracker pointers).

### Acceptance scenarios

- [x] **A2.1 — Phases cite the technical spec and do not list files**
  - Journey: Create any feature or bugfix, steps 5–6
  - Check: agent
  - Given a feature or bugfix whose technical spec already exists
  - When promote to implementation phases extends the root
  - Then each new packet cites that spec, has no **Deliverables** heading, and includes **Approach** only when slice flows do not already order the work

- [x] **A2.2 — Landing lines are the file contract**
  - Journey: Implement a phase, step 2
  - Check: agent
  - Given a rule with a **Lands in** line
  - When an implementer looks up where code changes
  - Then that line is binding, and the tech seed no longer calls paths advisory

- [x] **A2.3 — The brief reads slices, not a file list**
  - Journey: Implement a phase, step 1
  - Check: agent
  - Given a phase whose **Read first** names slices
  - When the phase brief is built
  - Then it cites **Goal** and **Done when**, cites **Approach** only when that heading exists, and takes paths from **Lands in** lines inside that range

- [x] **A2.4 — Approach orders slices or is omitted**
  - Journey: Implement a phase, step 3
  - Check: agent
  - Given slice flows that already order the work
  - When the packet is written
  - Then **Approach** is absent; when the flows do not give an order, **Approach** orders slices or delivery steps and cites rule ids

- [x] **A2.5 — Gates and Close-out stay separate**
  - Journey: Implement a phase, step 4
  - Check: agent
  - Given a new phase packet
  - When the packet is written
  - Then **Gates** and **Close-out** remain separate sections

- [x] **A2.6 — A different file is recorded in Close-out**
  - Journey: Implement a phase, step 5
  - Check: agent
  - Given a phase that edits a file other than its **Lands in** line
  - When Close-out is written
  - Then that departure is recorded there

- [x] **A2.7 — Old file lists stop being the contract**
  - Journey: Resume a folder that skipped tech, step 4
  - Check: agent
  - Given an older packet that still lists files, and a technical spec that now exists
  - When a later phase is implemented
  - Then the **Lands in** lines are the contract, and the old file list is not

- [x] **A2.8 — The tracker points at goal and done when**
  - Journey: —
  - Check: agent
  - Given a tracker phase body for a new packet
  - When that body is written
  - Then it cites **Goal** and **Done when**, cites **Approach** only when the packet has that heading, and does not cite **Deliverables**

- [x] **A2.9 — A doc update is a Done when line**
  - Journey: —
  - Check: agent
  - Given a phase that changes a surface named by Documenting changes
  - When that phase is written
  - Then **Done when** names the update, and there is no landing row or deliverables row for it

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/always-emit-tech/` exits 0

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A2.1-A2.9 | agent | Close-out quotes the edited section |
| Tier verify | automated | This folder's validate exits 0 |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate spec_docs/always-emit-tech/` exited 0 on 2026-12-04. Each scenario below was checked against the edited section.
  - **A2.1.** `skills/spec/templates/root.md` › Phase — "No Deliverables heading. Approach only when slice flows do not already order the work." **Read first** cites the technical spec. `skills/spec/stages/plan.md` › What to write — "Do not emit **Deliverables**." `skills/spec/design-quality.md` › Ready to implement — "Do not cite Design because `tech` was `skipped`." Slice coverage: "Do not pass because tech was skipped."
  - **A2.2.** `skills/spec/stages/tech-specs.md` › Close to the code — "That line is binding." `skills/spec/templates/tech.md` path comment — "Each **Lands in** line is the file list." It no longer calls paths advisory. `skills/spec/design-quality.md` › Ready to implement — "**Lands in** lines name real modules discovered while exploring."
  - **A2.3.** `skills/spec/stages/implement.md` › Phase brief — "Cite **Approach** only when that heading exists. MUST NOT cite **Deliverables**." Scoped paths are "The **Lands in** lines inside the **Read first** range."
  - **A2.4.** `skills/spec/stages/plan.md` › Approach contract — "Omit **Approach** when slice flows already order the work." When present, "order slices or delivery steps and cite rule ids in full form." `skills/spec/design-quality.md` › Approach (guiding vs pasteable) — "It does not list files, symbols, or sketches."
  - **A2.5.** `skills/spec/templates/root.md` › Phase — "Gates and Close-out stay separate sections. Do not merge them." The seed still has `### Gates` and then `### Close-out`.
  - **A2.6.** `skills/spec/stages/tech-specs.md` › Close to the code — "A phase that edits a different file records the departure in that phase **Close-out**."
  - **A2.7.** `skills/spec/SKILL.md` › Spec docs — "an older packet file list is not the contract either." `skills/spec/stages/implement.md` › Phase selection — "Once `<slug>.tech.md` exists, those **Lands in** lines are the contract. An older packet file list is not."
  - **A2.8.** `skills/spec/stages/linear-sync/tracker-phases.md` › Tracker Phase body — cites **Goal** and **Done when**. "Approach | only when the packet has that heading." "Do not copy a file list and do not cite **Deliverables**." The canon banner still says re-read `<slug>.md` from the repo.
  - **A2.9.** `skills/spec/stages/plan.md` › Pre-flight collect — "add a **Done when** line that names the update" and "Do not add a landing row or a deliverables row for that doc update." `skills/spec/stages/fill-conventions.md` › Q12 (documenting changes) — "adds a **Done when** line on the phase that changes the surface. It does not add a landing row or a deliverables row."
- Deviations: none
- Follow-ups: none
- Blocked: none
- Ran while awaiting: —

## Phase 3 — Checks and guides

**In short:** Audit and the guides follow landing lines, and stored skips still validate.

**Goal:** The checklist, the validator, and the guides describe this lifecycle, and older folders still parse.

**Covers:** G5 (workflow matches), SL5 (checks and guides), SL5/R1 (audit landing), SL5/R2 (validator reads skipped), SL5/R3 (drop code scope), SL5/R4 (guides match)

**Read first:**

- [always-emit-tech.tech.md › Shared / Generalised](./always-emit-tech.tech.md#shared--generalised)
- [always-emit-tech.tech.md › SL5 (checks and guides)](./always-emit-tech.tech.md#sl5-checks-and-guides)
- [always-emit-tech.tech.md › Cross-cutting boundaries and rollout](./always-emit-tech.tech.md#cross-cutting-boundaries-and-rollout)

**Tier reason:** Medium — stored skips must keep parsing, and the fixture run shows a break

**Not in this phase:** Stage routing from phase 1, and packet shape from phase 2. Do not bulk-rewrite active folders or `spec_docs/archive/`. The root seed, the skill Code scope section, and the writing-style root glance already match phase 1.

**Deliverables:**

- `skills/spec/analysis-checklist.md` — extend
- `skills/spec/stages/audit.md` — extend
- `skills/spec/scripts/validate` — extend
- `skills/spec/scripts/fixtures/lean-skipped-ok/lean-skipped-ok.md` — extend
- `skills/spec/scripts/fixtures/design-only-ok/design-only-ok.md` — extend
- `skills/spec/scripts/fixtures/tech-emitted-ok/tech-emitted-ok.md` — extend
- `README.md` — extend
- `spec_docs/README.md` — extend
- `skills/spec/templates/spec-docs-readme.md` — extend

**Approach** (advisory):

1. **`skills/spec/analysis-checklist.md`** — **Landing sites** flags a missing or wrong path. **Code scope**, **Paths**, **Packets vs siblings**, **Unjustified new file**, and **Done when gaps** use **Lands in** lines. **Thin doc** says rewrite, and does not offer skip. **Skipped gate** on an active folder means write the technical spec before implement. Do not flag `spec_docs/archive/` for a missing technical spec. Reminder: SL5/R1 (audit landing).
2. **`skills/spec/stages/audit.md`** — The read step does not treat `skipped` as a finished skip. An active folder with `tech: skipped` means write the technical spec before implement. Reminder: SL5/R1 (audit landing).
3. **`skills/spec/scripts/validate`** — `check_root_tech` still accepts stored `pending`, `emitted`, and `skipped`. Do not add an error when `## Code scope` is absent or present. Leave `root_has_code_scope` as a legacy detector beside `design_has_proposal`. Do not fail a packet that still has **Deliverables**. Reminder: SL5/R2 (validator reads skipped), Shared/R1 (tech values).
4. **`skills/spec/scripts/fixtures/lean-skipped-ok/lean-skipped-ok.md`** — Change Goal and Source so they do not call skip the create outcome. Keep `tech: skipped` and the missing tech file so the parse stays green. Reminder: SL5/R2 (validator reads skipped).
5. **`skills/spec/scripts/fixtures/design-only-ok/design-only-ok.md`** and **`skills/spec/scripts/fixtures/tech-emitted-ok/tech-emitted-ok.md`** — Remove `## Code scope`. Other fixtures may keep the section. Reminder: SL5/R3 (drop code scope).
6. **`README.md`**, **`spec_docs/README.md`**, **`skills/spec/templates/spec-docs-readme.md`** — Describe create as Design plus a starter root, then a required technical spec, then phases on the root. Remove the lean-packet skip and the binding deliverables list. Say **Lands in** lines and technical-spec sketches bind, **Approach** stays advisory when present, and wireframes stay advisory. The conventions blurb follows the read rule in Shared/R3 (read and lookup). Reminder: SL5/R4 (guides match).
7. **Compatibility** — The fixture validates are the gate for stored `skipped`, leftover `## Code scope`, and leftover **Deliverables**. Do not add a human close for that parse. Epics stay the preserve callout from SL1/R1 (no lean packet). Reminder: the tech **Cross-cutting boundaries and rollout** section.

### Acceptance scenarios

- [x] **A3.1 — Audit flags a bad landing line**
  - Journey: —
  - Check: agent
  - Given the landing-sites and thin-doc checks
  - When a technical spec has a missing or wrong path, or only restates the design
  - Then audit flags it, tells the author to rewrite a thin doc, and does not offer skip

- [x] **A3.2 — An active skip means write tech first**
  - Journey: Resume a folder that skipped tech, step 1
  - Check: agent
  - Given an active folder with `tech: skipped`
  - When audit reads it
  - Then it says write the technical spec before implement, and an archive folder with no technical spec is not flagged

- [x] **A3.3 — A stored skip still validates**
  - Journey: —
  - Check: automated
  - Given `lean-skipped-ok` with `tech: skipped`, no technical spec, and a Goal that does not call skip the create outcome
  - When validate runs on that folder
  - Then it exits 0

- [x] **A3.4 — A root without a code-scope table still validates**
  - Journey: —
  - Check: automated
  - Given `design-only-ok` and `tech-emitted-ok` with no `## Code scope`
  - When validate runs on each folder
  - Then each exits 0

- [x] **A3.5 — An old packet with a file list still validates**
  - Journey: —
  - Check: automated
  - Given `plan-or-later-ok`, which still has `## Code scope` and **Deliverables**
  - When validate runs on that folder
  - Then it exits 0

- [x] **A3.6 — The guides describe the same lifecycle**
  - Journey: —
  - Check: agent
  - Given the project README, the spec-docs README, and the spec-docs readme template
  - When an author reads the lifecycle
  - Then create is Design plus a starter root, then a required technical spec, then phases, and landing lines bind

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/always-emit-tech/` exits 0
- [x] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/lean-skipped-ok/` exits 0
- [x] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/design-only-ok/` exits 0
- [x] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/tech-emitted-ok/` exits 0
- [x] `/bin/sh skills/spec/scripts/validate skills/spec/scripts/fixtures/plan-or-later-ok/` exits 0
- [x] Project docs updated per Documenting changes

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A3.1, A3.2, A3.6 | agent | Close-out quotes the edited section |
| A3.3-A3.5 | automated | Each named fixture validate exits 0 |
| Tier verify | automated | This folder's validate exits 0 |

**Ask-before:** —

### Close-out

- Verified: On 2026-12-04, these commands exited 0: `validate spec_docs/always-emit-tech/`, `validate skills/spec/scripts/fixtures/lean-skipped-ok/`, `design-only-ok/`, `tech-emitted-ok/`, and `plan-or-later-ok/`.
  - **A3.1.** `skills/spec/analysis-checklist.md` › Landing sites — "A **Lands in** line is missing, or the path it names is wrong." Thin doc — "Rewrite it. Do not offer skip via `tech: skipped`."
  - **A3.2.** `skills/spec/analysis-checklist.md` › Skipped gate — "Say write the technical spec before implement." "Do not flag `spec_docs/archive/` for a missing technical spec." `skills/spec/stages/audit.md` › Workflow step 3 — "Do not treat `tech: skipped` as a finished skip."
  - **A3.3.** `lean-skipped-ok` validate exited 0. Goal: "Skip is not the create outcome." Frontmatter stays `tech: skipped` with no technical spec.
  - **A3.4.** `design-only-ok` and `tech-emitted-ok` validate exited 0. Neither root has `## Code scope`.
  - **A3.5.** `plan-or-later-ok` validate exited 0. That fixture still has `## Code scope` and **Deliverables**.
  - **A3.6.** `README.md` › Write and iterate — create is Design plus a starter root, then promote always writes the technical spec, then phases. `spec_docs/README.md` › Folder lifecycle — "Create is Design plus a starter root, then a required technical spec, then phases on the root." Binding: "Each **Lands in** line is the file contract." The same sentences are in `skills/spec/templates/spec-docs-readme.md`.
  - Failure modes checked: a missing or wrong landing line is flagged; a thin doc is rewritten and skip is not offered; an active skip says write tech first; an archive folder is not flagged for a missing technical spec; stored skip, a root without code scope, and an old packet with Deliverables still validate.
- Deviations: none
- Follow-ups: none
- Blocked: none
- Ran while awaiting: —

