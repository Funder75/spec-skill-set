---
kind: feature
epic: n/a
depends_on: spec_docs/always-emit-tech
work_item: n/a
tracker_spec_url: n/a
progress: archived
tech: skipped
---

# Tech and phase skim

- **Design:** [tech-skim-clarity.design.md](./tech-skim-clarity.design.md)
- **Tech:** n/a

## Source

> Findings in `spec_docs/todos.md` after the file rework: slice leads, system footprint, Shared / Generalised, the word Shapes, and Covers as a wall of ids. Lands after always-emit tech, which decides where file facts live.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| `skills/spec/templates/tech.md` | Tech seed | Footprint, Shared / Generalised, Shapes, rules first | Slice lead, Shared, Data shapes |
| `skills/spec/stages/tech-specs.md` | Promote | Slicing prose matches the old headings | Same names and the slice lead |
| `skills/spec/templates/root.md` | Phase seed | Covers is one fill-in line | Covers is a bullet list |
| `skills/spec/stages/plan.md` | Phases | Covers described as an id string | Require the bullet list |
| `skills/spec/writing-style.md` | Style | Names the old section labels | Use the new labels |
| `skills/spec/scripts/` | Validator | Fixtures use the old headings | Fixtures follow the new skim |
| `spec_docs/README.md` | Tree guide | Mentions Shared / Generalised | Use the Shared name |

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Skim labels | Done | Low | automated | — | — | n/a |

## Phase 1 — Skim labels

**In short:** One pass puts the skim labels in the seeds and stages, and lists phase coverage as bullets.

**Goal:** The tech seed, phase seed, promote stage, and phase stage use the skim labels, and the emitted-tech fixture matches.

**Covers:**

- G1 (slice lead)
- G2 (drop footprint)
- G3 (shared zone)
- G4 (data shapes)
- G5 (covers list)

**Read first:**

- [tech-skim-clarity.design.md › Goals](./tech-skim-clarity.design.md) — G1 (slice lead), G2 (drop footprint), G3 (shared zone), G4 (data shapes), G5 (covers list)
- [tech-skim-clarity.design.md › Skim a technical spec](./tech-skim-clarity.design.md)
- [tech-skim-clarity.design.md › Skim a phase](./tech-skim-clarity.design.md)
- [tech-skim-clarity.design.md › Decisions](./tech-skim-clarity.design.md) — D1 (boundary in the lead), D2 (shared stays put), D3 (data shapes), D4 (covers bullets)

**Tier reason:** Low — the labels and their order are already decided, so the edit is mechanical.

**Not in this phase:**

- **Skip and file lists.** Whether a technical spec can be skipped, where files are listed, and what Approach contains stay with always-emit-tech.
- **Other merges.** Gates and Close-out stay separate. Shared stays one zone.
- **Archive.** Folders under `spec_docs/archive/` stay as they are.
- **Nearby wording.** `analysis-checklist.md` and `design-quality.md` keep their current Covers wording.
- **States.** Empty, error, and permission do not apply. This pass does not touch a user flow or stored data.

**Deliverables:**

- `skills/spec/templates/tech.md` — extend: slice lead, drop the footprint table, Shared, Data shapes
- `skills/spec/stages/tech-specs.md` — extend: slicing prose uses those names and the slice lead
- `skills/spec/templates/root.md` — extend: Covers fill-in is a bullet list; sample link says Shared
- `skills/spec/stages/plan.md` — extend: Covers must be that bullet list
- `skills/spec/writing-style.md` — extend: skim names the slice lead, Shared, and Data shapes
- `skills/spec/scripts/fixtures/tech-emitted-ok/tech-emitted-ok.tech.md` — extend: heading Shared
- `skills/spec/scripts/fixtures/tech-emitted-ok/tech-emitted-ok.md` — extend: Read first link says Shared
- `spec_docs/README.md` — extend: the tech role names the zone Shared

**Approach** (advisory):

**In short:** Edit each file below in order. Leave skip-tech, file lists, and Approach rules alone.

1. **`skills/spec/templates/tech.md`** — Remove the system footprint section. See G2 (drop footprint). Before Rules on each slice, and once at the top of a flat body, add a short description and one boundary sentence. See G1 (slice lead). Rename the shared zone to Shared and put one purpose line under that heading. See G3 (shared zone). Rename each Shapes subsection to Data shapes. See G4 (data shapes). Update the seed comments that still use the old headings.

```md
## SL1 (short name)

This slice owns one capability.

It leaves unrelated work to another slice.

### Rules
```

2. **`skills/spec/stages/tech-specs.md`** — In **Shared promotion**, the destination heading is Shared. See G3 (shared zone). Tell the author to write the slice lead before rules. See G1 (slice lead). Drop any instruction to emit a system footprint table. See G2 (drop footprint). Call the field-table subsection Data shapes. See G4 (data shapes).
3. **`skills/spec/templates/root.md`** — Replace the single Covers fill-in with a bullet list. Each bullet is one full id, or a tight group of related ids. See G5 (covers list). Point the sample Read first link at Shared. See G3 (shared zone). Do not add a Deliverables heading back.

```md
- G1 (short name)
- SL1 (short name), SL1/R1 (short name)
```

4. **`skills/spec/stages/plan.md`** — In the phase-block **Covers** row, and in step 5 of **Phases from tech slices**, require that same bullet list. A comma-separated paragraph is not the form. See G5 (covers list). Do not change skip-tech or Approach rules.
5. **`skills/spec/writing-style.md`** — Under **Skimming**, say a technical spec opens on the slice lead, then rules, and that field tables sit under Data shapes. Keep the existing Shared skim sentence. See G1 (slice lead), G3 (shared zone), and G4 (data shapes).
6. **`skills/spec/scripts/fixtures/tech-emitted-ok/tech-emitted-ok.tech.md`** — Rename `## Shared / Generalised` to `## Shared`. See G3 (shared zone).
7. **`skills/spec/scripts/fixtures/tech-emitted-ok/tech-emitted-ok.md`** — Point the Read first link text and anchor at Shared. See G3 (shared zone).
8. **`spec_docs/README.md`** — In the tech role cell, name the zone Shared, then slices or a flat body. See G3 (shared zone). The cell today says "Shared / vertical slices".

### Acceptance scenarios

- [x] **A1.1 — Shared is one zone**
  - Journey: Skim a technical spec, step 1
  - Check: agent
  - Given a multi-slice technical seed
  - When the reader opens the zone two slices share
  - Then the heading is Shared, with one purpose line, and the emitted-tech fixture and the tree guide use that name
- [x] **A1.2 — The slice opens on its lead**
  - Journey: Skim a technical spec, step 2
  - Check: agent
  - Given the tech seed
  - When the reader opens a slice, or the top of a flat body
  - Then a short description and one boundary sentence come before Rules
- [x] **A1.3 — Field tables are Data shapes**
  - Journey: Skim a technical spec, step 3
  - Check: agent
  - Given the tech seed
  - When the reader looks for field tables after the rules
  - Then that subsection is named Data shapes, in Shared and in the slice
- [x] **A1.4 — No footprint table**
  - Journey: Skim a technical spec, step 4
  - Check: agent
  - Given the tech seed and the promote stage
  - When the reader looks for a system footprint section
  - Then that section is gone, and boundary ownership sits in the slice lead or the cross-cutting section
- [x] **A1.5 — The phase still opens on its goal**
  - Journey: Skim a phase, step 1
  - Check: agent
  - Given the phase seed
  - When the reader opens a phase packet
  - Then Goal is still the first binding line
- [x] **A1.6 — Covers is a bullet list**
  - Journey: Skim a phase, step 2
  - Check: agent
  - Given the phase seed and the phase stage
  - When the reader scans Covers
  - Then each bullet is one full id or a tight group, and a single comma-separated paragraph is not the form
- [x] **A1.7 — Read first stays links**
  - Journey: Skim a phase, step 3
  - Check: agent
  - Given the phase seed
  - When the reader opens Read first
  - Then it is links to the sections to read, not a restatement of those sections

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/tech-skim-clarity/`

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1 | agent | Seed, fixture, and tree guide say Shared |
| A1.2 | agent | Slice lead sits before Rules |
| A1.3 | agent | Field tables are named Data shapes |
| A1.4 | agent | Footprint section is absent |
| A1.5 | agent | Phase seed still opens on Goal |
| A1.6 | agent | Covers fill-in is a bullet list |
| A1.7 | agent | Read first stays a link list |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate spec_docs/tech-skim-clarity/` exit 0; fixture validate also exit 0. A1.1 — `skills/spec/templates/tech.md` `## Shared` + purpose line; fixture heading Shared; `spec_docs/README.md` tech role names Shared. A1.2 — slice lead placeholders before `### Rules` in tech seed. A1.3 — `### Data shapes` under Shared and under the slice. A1.4 — no System footprint in tech seed; tech-specs.md drops footprint table. A1.5 — root.md packet still opens on `**Goal:**`. A1.6 — Covers is a bullet list in root.md; plan.md requires that form. A1.7 — Read first remains link bullets (Shared anchor `#shared`).
- Deviations: 2026-12-04 — review fail: Close-out had bare cite that broke validate; fixed wording and re-ran Done when.
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —
