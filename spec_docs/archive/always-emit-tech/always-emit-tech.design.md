# Always emit tech

## Proposal

- **What:** Every feature and bugfix gets a technical spec, and the phase packet stops listing files.
- **Why:** The technical spec already says where each rule lands. A skip path, a code-scope table, and a deliverables list repeat that, and they drift.

Create no longer offers a lean packet that skips the technical spec. Promote no longer offers skip. The technical spec's landing lines are the only binding file contract. A phase says which slice to read and how to prove it. It records an order only when the slices do not already give one. It does not walk the work file by file.

- **Who and when:** Spec authors and coding agents creating a folder, promoting it, or implementing a phase.

## Out of scope

- Rewriting folders under `spec_docs/archive/`.
- Slice lead sentences, dropping the system-footprint table, renaming Shared or Shapes, and turning Covers into a bullet list. Those belong to `tech-skim-clarity`.
- Merging Gates and Close-out. Gates say who must prove a check. Close-out is the record after the run. The phase Close column says who may mark the phase done.
- Splitting the `/spec` skill into several commands, or rebranding the product.
- A migration command that rewrites older folders in bulk.

## Goals and acceptance criteria

**In short:** Technical specs are always written. Landing lines are the file contract. Phase packets carry execution only. The root drops the code-scope table.

### G1 (always emit tech) — New work always has a technical spec before phases

- Create writes design plus a starter root at `tech: pending`. It does not write phases in that turn, and it does not offer a lean packet.
- Promote to technical specs always writes `<slug>.tech.md` and sets `tech: emitted`. It does not offer skip.
- Root `tech` is only `pending` or `emitted`. New writes do not use `skipped`.
- A small change still gets a technical spec. One concern stays a short flat document. It is not omitted.
- The technical spec must add landing detail. A body that only restates the design is rewritten, not skipped.
- A folder that already has `tech: skipped` resumes by writing the technical spec before the next phase. It is not left on the skip path.
- Explore may still conclude that no folder is needed. Create itself no longer offers "no folder" as a lean-packet alternative.

### G2 (binding landing) — Where code lands is stated once, on the technical spec

- Each rule, type, interface, stored state, and screen names the file and the symbol it extends or adds. That landing line is binding.
- A phase that lands somewhere else records the departure in Close-out.
- Paths and sketches on the technical spec are no longer advisory.
- Sketches stay on the technical spec, next to the type they clarify.

### G3 (execution packet) — A phase packet orders and proves the work

- Promote to implementation phases still extends the root in place. It does not write a separate plan file.
- Each phase keeps Goal, Covers, Read first, Not in this phase, acceptance scenarios, Done when, Gates, Ask-before, and Close-out.
- Deliverables are removed. There is no second file list on the phase.
- Read first always cites the technical spec: whole slices when the doc is sliced, or the flat document when it is not.
- Approach is advisory, and it is omitted when there is nothing to sequence. Include it only when this phase needs an order the slice flows do not already give. When present, it orders slices or delivery steps and cites rule ids. It does not list files, symbols, or sketches, and it does not include a sentence that only says the flows already decide the order.
- A documentation update required by project conventions is a Done when line on the phase that changes the surface. It is not a fake landing row.

### G4 (drop code scope) — The root no longer carries a change table

- New roots do not include a Code scope section.
- Before a technical spec exists, the agent may read the repo, and convention lookup uses the home tree then the root readme.
- After the technical spec exists, convention lookup uses the landing paths in that spec.
- The root is not a second map of files the phase will edit.

### G5 (workflow matches) — Routing, handoff, and checks follow the same contract

- `/spec next` at design offers promote to technical specs. It does not offer a skip.
- The implement brief cites Goal and Done when. It cites Approach only when that phase has one. It does not cite Deliverables. Paths for the phase come from landing lines inside the Read first range.
- Tracker phase text points at those same sections. It does not point at Deliverables, and it does not point at Approach when the phase has none.
- Audit checks landing lines for missing or wrong paths. It does not require a code-scope row or a deliverables row.
- Stages, templates, the validator, fixtures, the project readme, and the spec-docs readme describe this contract.
- Archived folders stay as they are.

## User journeys

**In short:** Create never skips the technical spec. Planning does not restate files. Implementation reads the technical spec for where code lands.

### Create any feature or bugfix

Starting point: An author starts a folder, including a small change.

1. The author approves the design in chat.
2. The agent writes the design and a starter root at `tech: pending`, with no phases and no technical spec yet.
3. The author promotes to technical specs.
4. The agent writes the technical spec, including a short flat one when the change has a single concern, and sets `tech: emitted`.
5. The author promotes to implementation phases.
6. The agent adds phases that cite the technical spec and do not list files.

End state: The folder has a design, a technical spec, and phases. Nothing in the folder records a skipped technical spec.

Goes wrong when:

- A small change is stored with no technical spec. G1 (always emit tech) prevents that.
- The phase repeats every landing path. G3 (execution packet) prevents that.

Covers: G1 (always emit tech), G3 (execution packet), G4 (drop code scope)

### Implement a phase

Starting point: A phase is ready and the technical spec exists.

1. The agent reads the slices named in Read first.
2. It uses landing lines in those slices as the files to change.
3. When the phase has Approach, the agent follows that order. When it does not, the agent follows the slice flows.
4. It runs the phase checks and writes Close-out on the root.
5. If a file differs from a landing line, Close-out records that departure.

End state: The code matches the technical spec, or the departure is written down. The phase packet was not a second design.

Goes wrong when:

- The brief sends the agent to a deliverables list that disagrees with the technical spec. G5 (workflow matches) prevents that.

Covers: G2 (binding landing), G3 (execution packet), G5 (workflow matches)

### Resume a folder that skipped tech

Starting point: An existing folder has `tech: skipped` and phases already on the root.

1. The next step offers writing the technical spec, not another phase.
2. The agent writes the technical spec from the design and from the code those phases already named.
3. The root becomes `tech: emitted`. Later phases cite that spec.
4. File lists left on the old packets are not the contract once the technical spec exists.

End state: The folder is on the same path as new work. Skip is not a state the workflow keeps.

Goes wrong when:

- Implement continues against the old file list and never writes the technical spec. G1 (always emit tech) prevents that.

Covers: G1 (always emit tech), G2 (binding landing)

## Constraints

- **Preserve:** Epics stay a single overview with no root and no technical spec. Design stays free of file tables. Locked design still stops silent edits. Phases stay on the root, with one status table.

## Decisions

### D1 (no skip path) — Technical specs are mandatory for feature and bugfix work

- **Date:** 2026-12-04 · **Area:** Create and promote
- **Why:** The skip path existed to keep small work light. It forced a second file list on the phase, because there was nowhere else to put landing paths. A short flat technical spec is the lighter contract.
- **Rejected:** Keeping skip for chores. Keeping an emit bar that can still choose skip.

### D2 (landing binds) — Landing lines are the file contract

- **Date:** 2026-12-04 · **Area:** Technical spec
- **Why:** The plan used to be the close-to-code document, so its file list was binding and the technical spec's paths were advisory. The technical spec now holds that detail. Two binding lists will drift.
- **Rejected:** Leaving paths advisory and keeping Deliverables as the binding list.

### D3 (approach orders slices) — Approach is omitted when nothing needs sequencing

- **Date:** 2026-12-04 · **Area:** Phase packet
- **Why:** Read first already loads slices. A file-grouped approach repeats landing lines and fights that order. A one-line Approach that only restates the slice flows is the same problem. Sequence across slices still needs a home when the flows do not give it.
- **Rejected:** Putting Approach on every phase. Deleting Approach. Keeping per-file steps with symbol intent and sketches.

### D4 (no code scope) — Drop the root change table

- **Date:** 2026-12-04 · **Area:** Root
- **Why:** The table restates landing lines once a technical spec exists, and it is easy to leave stale. Read access defaults to the repo. Package conventions follow landing paths after promote.
- **Rejected:** Keeping a coarse package table with no file detail. That is a third path concept with a weaker job.

### D5 (gates stay) — Gates and Close-out stay separate

- **Date:** 2026-12-04 · **Area:** Phase packet
- **Why:** They answer different questions: who proves the check, and what happened on the run. The confusion is adjacency, not duplicate facts.
- **Rejected:** Merging them into one section in this spec.
