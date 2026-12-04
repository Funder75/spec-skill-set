# Phase execution blueprint — technical

Technical surface for **phase-execution-blueprint**. [phase-execution-blueprint.design.md](./phase-execution-blueprint.design.md) owns scope, non-goals, and decisions. Cite them in full form (`see D1 (separate surfaces)`).

This file owns the phase-packet Approach rewrite, the Test plan heading, and the matching quality and handoff pointers. Review-rubric and cold-reader work stay with their own specs.

Requirements stay in HTML comments and stage prose. Active specs keep their current headings until a person re-promotes.

This body owns one concern: how phase packets describe build order and new tests without a second file list.

> **Agent — Mirror:** Extend the Approach author comments and sample heading in `skills/spec/templates/root.md`. Copy the existing Approach contract and Ready-check row shape when rewriting those sections. Add analysis-checklist rows the same way sibling precision checks were added.

> **Agent — Update callers:**
>
> - `skills/spec/templates/root.md` › phase packet Approach comments and heading
> - `skills/spec/stages/plan.md` › packet field table; Approach contract; Phases from tech slices step 5
> - `skills/spec/design-quality.md` › Ready to implement; Approach (guiding vs pasteable)
> - `skills/spec/analysis-checklist.md` › Missing — docs; Consistency
> - `skills/spec/stages/implement.md` › Phase brief
> - `skills/spec/stages/linear-sync/tracker-phases.md` › Tracker Phase body

### Rules

**In short:** Approach is an optional execution blueprint. Test plan names new tests. Done when stays verify-only. Lands in stays the only file contract. Checks and handoff cites match.

#### R1 (approach blueprint) — Approach states build order when present

**Lands in:** `skills/spec/templates/root.md` › phase packet Approach comments and `**Approach**` heading

**Lands in:** `skills/spec/stages/plan.md` › `### Approach contract`; packet field table **Approach** row; Phases from tech slices step 5

**Lands in:** `skills/spec/design-quality.md` › `### Approach (guiding vs pasteable)`

See G1 (actionable approach). Approach stays optional and advisory. Rewrite every current "no files, symbols, or sketches" ban that would block symbol-level wiring notes.

| Condition | Approach |
| --------- | -------- |
| Would only restate covered slices or flows already order the work | Omit the heading |
| Needs build order, a vertical compile or test checkpoint, or a non-obvious seam | Present (advisory) |

When Approach is present, it MUST state:

- Build order for the increment
- Vertical compile or test checkpoints where useful
- Non-obvious integration or wiring seams

Symbol-level wiring notes are allowed. Full file lists and pasted modules are not — see R3 (single file contract). Component and state tables stay in the tech **UI** subsection. Micro-step checklists stay out unless Project conventions require them.

> **Agent — Preserve:** Omit-when-flows-order stays. Advisory label stays. No Deliverables heading stays. Cite-once Approach reminders stay (see writing-style › Cite-once).

#### R2 (phase test plan) — Executable phases name new tests

**Lands in:** `skills/spec/templates/root.md` › new `### Test plan` (or bold **Test plan**) under each phase packet

**Lands in:** `skills/spec/stages/plan.md` › packet field table; Approach contract (or a sibling Test plan contract); Phases from tech slices guidance

See G2 (phase test plan) and D1 (separate surfaces). Test plan is binding for which new automated tests must exist for that phase. Done when keeps verify commands and regressions only. It MUST NOT replace Test plan.

| Phase kind | Test plan |
| ---------- | --------- |
| Changes executable behaviour (code under a Lands in line) | Required |
| Doc-only or prose-only | Omit, or mark not applicable with a one-line reason |

A required Test plan MUST name:

- New unit or integration tests to commit
- Key negative or failure cases for the increment
- Where those tests land (path or suite symbol)

Do not require red-before-green globally unless Project conventions already say so.

> **Agent — Preserve:** Done when tier verify and regression shape stays. Scenario title checkboxes stay. Gates owner rows stay.

#### R3 (single file contract) — Packets gain no second file list

**Lands in:** `skills/spec/templates/root.md` › phase packet author comments

**Lands in:** `skills/spec/stages/plan.md` › Approach contract MUST NOT list

See G3 (single file contract). New packets MUST NOT gain a Deliverables heading or any other file manifest. Approach and Test plan MAY name symbols or test paths. They MUST NOT duplicate or replace the Lands in contract on the technical spec.

| Surface | Role |
| ------- | ---- |
| Lands in lines | Sole binding file list |
| Approach | Advisory build order and seams |
| Test plan | Binding new-test list for the phase |
| Done when | Verify commands and regressions |

> **Agent — Preserve:** Shared/R2 (one file contract) wording across plan and implement stays. Scoped paths still mean Lands in inside Read first.

#### R4 (quality flags) — Checks catch Approach drift and empty Test plan

**Lands in:** `skills/spec/design-quality.md` › `## Ready to implement`

**Lands in:** `skills/spec/design-quality.md` › `### Approach (guiding vs pasteable)` Bad / Good table

**Lands in:** `skills/spec/analysis-checklist.md` › `## Missing — docs`

**Lands in:** `skills/spec/analysis-checklist.md` › Consistency **Packets vs siblings** / **Doc restatement** as needed

Rewrite the Ready row **Approach UI wiring** so it matches R1 (approach blueprint): ban restating tech UI tables and ban a second file list; allow symbol wiring notes. Add the rows below to Ready (Pass when) and Missing — docs (Flag when). Use the same check name in each file.

| Check | Pass when | Flag when |
| ----- | --------- | --------- |
| Approach as file list | Approach, when present, has no file-path build list that replaces Lands in | Approach lists source files as the file contract, or pastes modules |
| Empty Test plan | Each executable phase has a filled Test plan; doc-only phases omit or mark n/a with a reason | An executable phase has a blank Test plan, or Done when is used as the only new-test list |
| Approach omit noise | Approach is omitted when it would only restate covered slices | Approach is only a table of contents of Covers or Read first |

In design-quality, copy **Pass when**. In the analysis checklist, copy **Flag when**. Do not paste Pass when into Flag when.

#### R5 (handoff pointers) — Brief and tracker cite Test plan when present

**Lands in:** `skills/spec/stages/implement.md` › `### Phase brief` field table and control-field prose

**Lands in:** `skills/spec/stages/linear-sync/tracker-phases.md` › `### Tracker Phase body` section table and Root cites shape

Add **Test plan** beside Approach: required in the brief and Tracker Phase body only when the packet has that heading (including an n/a reason line). Omit the row when the heading is absent. Cite as a root-path cite, not pasted prose. MUST NOT cite Deliverables. MUST NOT treat Test plan paths as Scoped paths — Scoped paths stay Lands in inside Read first.

> **Agent — Preserve:** Goal and Done when cites stay required. Approach cite-when-present stays. Canon banner and pointer-only Tracker body stay.

#### R6 (no schema hop) — Guidance leaves the schema integer

**Lands in:** `skills/spec/templates/root.md` › phase packet comments and Test plan seed

See Design Constraints › Scope. This change stays in template comments, stage prose, and quality tables. `skills/spec/SCHEMA_VERSION` stays `1`. `skills/spec/UPDATE_CHANGES.md` gains no hop block.

`skills/spec/scripts/validate` stays unchanged. A later required heading check, or a validate check that rejects active specs missing Test plan, is the hop case.

> **Agent — Preserve:** A non-breaking template edit still uses the **No schema bump** box in `.github/PULL_REQUEST_TEMPLATE.md`.

### Data shapes

#### Test plan entry

**Lands in:** `skills/spec/templates/root.md` — new under each phase packet

Binding list for one phase. Prefer bullets over a wide table.

| Field | Required | Fill |
| ----- | -------- | ---- |
| New tests | yes when required | Name each new unit or integration test |
| Negatives | yes when required | Key failure cases the new tests cover |
| Lands | yes when required | Test path or suite symbol |
| Not applicable | when doc-only | One-line reason; omit New tests rows |

```markdown
### Test plan

- **New tests:** `parsePhaseApproach` rejects a file-list-only Approach
- **Negatives:** missing Test plan on an executable phase fails the Ready check
- **Lands:** `skills/spec/…` › suite or path (or the repo’s test layout)
```

For a doc-only phase:

```markdown
### Test plan

n/a — prose-only template comments; no executable behaviour in this phase.
```
