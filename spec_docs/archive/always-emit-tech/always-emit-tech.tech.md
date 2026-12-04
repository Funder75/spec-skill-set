# Always emit tech — technical

Technical surface for **always-emit-tech**. [always-emit-tech.design.md](./always-emit-tech.design.md) owns scope, non-goals, journeys, and decisions. Cite them in full form (`see D3 (approach orders slices)`). Do not restate those facts here.

## System footprint

| Boundary | Change | Owning slice |
| -------- | ------ | ------------ |
| Root `tech` | New writes: pending or emitted | SL1 (always write) |
| Landing lines | Binding file contract | SL2 (binding landing) |
| Phase packet | No file list; Approach optional | SL3 (execution packet) |
| Brief and tracker | Cite goal and done when | SL4 (handoff cites) |
| Validator and guides | No skip path; no scope table | SL5 (checks and guides) |

## Shared / Generalised

**In short:** New writes use two `tech` values. Landing lines are the only file list. Lookup uses the repo, then those lines.

### Rules

#### Shared/R1 (tech values)

**Lands in:** `skills/spec/SKILL.md` › Tech siblings (`Shared/R3 (tech state)`); `skills/spec/scripts/validate` › `check_root_tech`

- A new write of root `tech` MUST be `pending` or `emitted`. See G1 (always emit tech).
- Stages MUST NOT write `skipped`.
- `check_root_tech` MUST still accept a stored `skipped`. Existing folders and `spec_docs/archive/` keep validating. See D1 (no skip path).

> **Agent — Preserve:** An epic has no root and no `tech` key. Do not add one.

#### Shared/R2 (one file contract)

**Lands in:** `skills/spec/SKILL.md` › Spec docs binding paragraph; `skills/spec/templates/tech.md` › path comment

- The binding file list is each **Lands in** line in `<slug>.tech.md`.
- A phase, brief, tracker body, or root section MUST NOT add a second file list. See G2 (binding landing) and G4 (drop code scope).
- An older root may still contain `## Code scope`. That section is not the contract once `<slug>.tech.md` exists.
- Do not bulk-delete those sections from active folders or from `spec_docs/archive/`.

#### Shared/R3 (read and lookup)

**Lands in:** `skills/spec/stages/create-spec.md` › Convention lookup

The same steps are copied in five places. Update each copy.

- `skills/spec/SKILL.md` › Read only
- `skills/spec/stages/plan.md`
- `skills/spec/stages/implement.md` › Preconditions step 4
- `skills/spec/stages/tech-specs.md` › What to write
- `skills/spec/stages/fill-conventions.md` › Multi-tree lookup

- Before `<slug>.tech.md` exists, the agent MAY read the repo. Convention lookup reads the home tree README, then the root README for empty placeholders.
- After `<slug>.tech.md` exists, a package-tree README applies to **Lands in** paths under that package.
- There is no walk of a code-scope table.
- Home stays author-chosen. A path list MUST NOT decide home.

### Shapes

### `TechState`

**Lands in:** `skills/spec/templates/root.md` — extend frontmatter `tech`

New writes only. See Shared/R1 (tech values).

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| tech | pending or emitted | yes | skipped is not written | stage |

### State or storage

| State | Owner | Load | Refresh | Invalidate | Persisted? |
| ----- | ----- | ---- | ------- | ---------- | ---------- |
| tech | `<slug>.md` frontmatter | Stage detection | Emit or resume | — | yes |

## SL1 (always write)

**In short:** Create stops at design with `tech: pending`. Promote always writes the tech file. A stored `skipped` means write that file before the next phase.

### Rules

#### SL1/R1 (no lean packet)

**Lands in:** `skills/spec/stages/create-spec.md` › Packet path; `skills/spec/stages/explore.md` › Outcomes

- Packet path MUST drop the lean-packet branch, the skip-tech choice, and the create-time "no folder" offer.
- Ordinary create and create-spec-for write Design plus a starter root at `progress: design` and `tech: pending`, then stop. See G1 (always emit tech).
- That turn MUST NOT write phases or `<slug>.tech.md`.
- Investigate still reads the repo. It MUST NOT write `## Code scope`. See Shared/R3 (read and lookup).
- Explore MAY still conclude that no folder is needed.

> **Agent — Preserve:** Create-spec-for still writes no tech sibling and no phases in that turn. An epic stays one overview file.

#### SL1/R2 (promote writes tech)

**Lands in:** `skills/spec/stages/tech-specs.md` › Preconditions; `skills/spec/stages/tech-specs.md` › Emit bar; `skills/spec/stages/tech-specs.md` › Propose emit or skip

- Promote MUST write `<slug>.tech.md` and set `tech: emitted`. See G1 (always emit tech).
- Promote MUST NOT offer skip.
- A body that only restates Design is rewritten.
- One concern stays a short flat document.
- Remove the precondition that `tech: skipped` blocks promote.

#### SL1/R3 (skipped is resume)

**Lands in:** `skills/spec/SKILL.md` › Stage detection; `skills/spec/stages/implement.md` › Preconditions

- When `tech` is `skipped` and `<slug>.tech.md` is missing, `/spec next` and implement MUST offer writing the tech file.
- They MUST NOT start a phase. See G1 (always emit tech).
- After that write, set `tech: emitted`.
- When `progress` is already `plan` or later, leave `progress` unchanged.

### Flows or states

| From | Event | Guard | To | Side effect |
| ---- | ----- | ----- | -- | ----------- |
| design, pending | promote to tech | feature or bugfix | tech, emitted | write `.tech.md` |
| any, skipped | next or implement | no `.tech.md` | offer promote | do not start a phase |
| plan or later, skipped | tech file written | — | same progress, emitted | later phases cite the file |
| epic folder | promote or implement | `.epic.md` present | refuse | no tech file |

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Promote on an epic | refuse | `SKILL.md` › Stage detection |
| Tech body only restates Design | rewrite | `tech-specs.md` › Emit bar |
| Implement while `tech` is skipped | stop | `implement.md` › Preconditions |

## SL2 (binding landing)

**In short:** **Lands in** lines and the sketches beside them are binding. A phase that lands elsewhere records that in Close-out.

### Rules

#### SL2/R1 (lines bind)

**Lands in:** `skills/spec/stages/tech-specs.md` › Close to the code; `skills/spec/templates/tech.md` › binding comment; `skills/spec/design-quality.md` › Ready to implement

- Each rule, type, interface, stored state, and screen keeps a **Lands in** path and symbol. That line is binding. See G2 (binding landing) and Shared/R2 (one file contract).
- Delete the seed sentence that calls paths advisory.
- A phase that edits a different file records the departure in that phase **Close-out**.
- **Concrete paths** and **New files justified** judge **Lands in** lines.

#### SL2/R2 (sketches bind)

**Lands in:** `skills/spec/SKILL.md` › Spec docs binding paragraph; `skills/spec/templates/tech.md` › sketch comment

- A sketch next to the type it clarifies is binding shape. See D2 (landing binds).
- Phase **Approach**, when present, stays advisory. See D3 (approach orders slices).
- Chalk wireframes stay advisory.

## SL3 (execution packet)

**In short:** The packet cites slices and proves the work. It does not list files. Approach appears only when slices need an order the flows do not give.

### Rules

#### SL3/R1 (drop deliverables)

**Lands in:** `skills/spec/templates/root.md` › phase packet; `skills/spec/stages/plan.md` › What to write; `skills/spec/design-quality.md` › Deliverables

- New packets MUST NOT include **Deliverables**. See G3 (execution packet).
- The sub-task table MUST NOT have a file-path column. Name the sub-task by slice or rule id.
- Replace the Deliverables good/bad examples with landing-line examples.

> **Agent — Preserve:** Do not delete **Deliverables** from `spec_docs/archive/` or from fixtures that only prove an old packet still parses.

#### SL3/R2 (approach optional)

**Lands in:** `skills/spec/stages/plan.md` › Approach contract; `skills/spec/templates/root.md` › Approach block; `skills/spec/design-quality.md` › Approach (guiding vs pasteable)

- Omit **Approach** when slice flows already order the work. See D3 (approach orders slices).
- When present, it orders slices or delivery steps and cites rule ids.
- It MUST NOT list files, symbols, or sketches.
- It MUST NOT be a sentence that only says the flows already decide the order.
- It stays advisory.
- **Approach UI wiring** follows that limit. Component and state detail stays in the tech **UI** subsection.

#### SL3/R3 (read first cites tech)

**Lands in:** `skills/spec/stages/plan.md` › What to write; `skills/spec/stages/plan.md` › Phases from tech slices; `skills/spec/design-quality.md` › Ready to implement › Read first

- **Read first** MUST cite whole slices, or the flat tech document when there are no slices. See G3 (execution packet).
- Remove the branch that cites Design because `tech` is `skipped`.
- **Slice coverage** no longer has a pass for skipped tech.
- Historical `.logic.md`, `.contracts.md`, and `.ui.md` dual-read stays until a person converts them.

#### SL3/R4 (docs on done when)

**Lands in:** `skills/spec/stages/plan.md` › Pre-flight collect; `skills/spec/stages/fill-conventions.md` › `Q12 — Documenting changes`

- When Documenting changes applies, add a **Done when** line on the phase that changes the surface. See G3 (execution packet).
- Do not add a landing row or a deliverables row for that doc update.
- The documenting-changes why-line matches that: Done when only.

## SL4 (handoff cites)

**In short:** The implement brief and the tracker phase point at Goal and Done when. Paths come from landing lines inside Read first. Approach is cited only when the packet has it.

### Rules

#### SL4/R1 (brief paths)

**Lands in:** `skills/spec/stages/implement.md` › Phase brief; `skills/spec/stages/implement.md` › Phase selection

- The brief cites **Goal** and **Done when**. See G5 (workflow matches).
- It cites **Approach** only when that heading exists. See SL3/R2 (approach optional).
- Drop the required **Deliverables** row.
- **Scoped paths** are the **Lands in** lines inside the **Read first** range. See Shared/R2 (one file contract).
- A resumed `Started` phase inspects the working tree on those landing paths.

#### SL4/R2 (tracker pointers)

**Lands in:** `skills/spec/stages/linear-sync/tracker-phases.md` › Tracker Phase body

- The tracker body cites **Goal** and **Done when**. See G5 (workflow matches).
- It cites **Approach** only when the packet has that heading.
- It MUST NOT cite **Deliverables**.
- Keep the canon banner and the pointer-only body.

## SL5 (checks and guides)

**In short:** Audit checks landing lines. The validator still reads `skipped` and does not require a code-scope table. The readmes describe the same lifecycle.

### Rules

#### SL5/R1 (audit landing)

**Lands in:** `skills/spec/analysis-checklist.md`; `skills/spec/stages/audit.md` › read step

- **Landing sites** flags a missing or wrong path. See G5 (workflow matches).
- **Code scope**, **Paths**, **Packets vs siblings**, **Unjustified new file**, and **Done when gaps** use landing lines.
- **Thin doc** says rewrite. It MUST NOT offer skip via `tech: skipped`.
- **Skipped gate** on an active folder means write the tech file before implement. See SL1/R3 (skipped is resume).
- Do not flag `spec_docs/archive/` for a missing tech file.
- `audit.md` MUST NOT treat `skipped` as a finished skip.

#### SL5/R2 (validator reads skipped)

**Lands in:** `skills/spec/scripts/validate` › `root_has_code_scope`; `skills/spec/scripts/validate` › `check_proposal_led_design`; `skills/spec/scripts/fixtures/lean-skipped-ok/lean-skipped-ok.md`

- Stored `tech` values stay `pending`, `emitted`, and `skipped`. See Shared/R1 (tech values).
- Do not add an error when `## Code scope` is absent or present.
- `root_has_code_scope` stays a legacy detector next to `design_has_proposal`. New designs still trip proposal-led bans through `## Proposal`.
- `lean-skipped-ok` stays green as a stored-`skipped` parse. Change its Goal and Source so they do not call skip the create outcome.
- Do not fail a packet that still has **Deliverables**. Stages stop writing that heading. See SL3/R1 (drop deliverables).

#### SL5/R3 (drop code scope)

**Lands in:** `skills/spec/templates/root.md` › starter body; `skills/spec/SKILL.md` › Code scope; `skills/spec/writing-style.md` › Root

- The root seed MUST NOT include `## Code scope`. See G4 (drop code scope) and Shared/R2 (one file contract).
- Replace `SKILL.md` › Code scope with the read rule in Shared/R3 (read and lookup).
- The writing-style root glance lists Progress, tech, sibling links, Source, and Phases.
- `design-only-ok` and `tech-emitted-ok` omit `## Code scope`. Fixtures that still have the section may keep it.

#### SL5/R4 (guides match)

**Lands in:** `README.md`; `spec_docs/README.md` › path table, Folder lifecycle, How to use, Reading these docs; `skills/spec/templates/spec-docs-readme.md`

- Describe create as Design plus a starter root, then a required tech file, then phases on the root. See G5 (workflow matches).
- Remove the lean-packet skip and the binding deliverables list.
- Say landing lines and tech sketches bind. Say Approach stays advisory when present. Wireframes stay advisory.
- The conventions blurb in `spec_docs/README.md` follows Shared/R3 (read and lookup).

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Active folder `tech: skipped` | flag write-tech-first | `analysis-checklist.md` › Skipped gate |
| Landing line missing or wrong | flag | `analysis-checklist.md` › Landing sites |
| Archive folder lacks a tech file | allow | do not flag archive |

## Cross-cutting boundaries and rollout

- **Compatibility.** Stored `skipped`, leftover `## Code scope`, and leftover **Deliverables** stay valid parses. No bulk rewrite of active folders or of `spec_docs/archive/`. **Maps to:** Gates (`skills/spec/scripts/validate` stays green on those fixtures).
- **Epics.** No root and no tech file. **Maps to:** the preserve callout on SL1/R1 (no lean packet).
