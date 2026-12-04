# Open questions split — technical

Technical surface for **open-questions-split**. [open-questions-split.design.md](./open-questions-split.design.md) owns scope, non-goals, journeys, and decisions; cite them in full form (`see D1 (question homes)`). Do not restate those Design-owned facts here.

This skill change splits Open questions homes and adds a soft promote confirm. It lands in skill prose, templates, checklists, and tree README markers — not application runtime.

## Shared

Items every slice depends on: Q identity, citation resolution, and post-lock numbering.

### Rules

#### Shared/R1 (q identity)

**Lands in:** `skills/spec/SKILL.md` › Spec docs › IDs; `skills/spec/writing-style.md` › IDs

- Every open question MUST keep the full form `Qn (short name)`.
- Design, Tech, and root Open questions MUST share one numbering sequence per folder.
- A bare `Q1` without its short name MUST remain a defect.

> **Agent — Preserve:** Existing folders keep their current Q numbers. Do not renumber settled items when adding a new home.

#### Shared/R2 (open cite resolve)

**Lands in:** `skills/spec/SKILL.md` › Spec docs › IDs; `spec_docs/README.md` › Reading these docs; `skills/spec/templates/spec-docs-readme.md` › Reading these docs

- `> **Open:** Qn (short name)` MUST resolve by searching, in order: `<slug>.design.md`, then `<slug>.tech.md` when present, then root `## Open questions` when present.
- README marker copy MUST name Design, Tech, and root as possible homes — not Design and root only.

#### Shared/R3 (post-lock product root)

**Lands in:** `skills/spec/SKILL.md` › Progress › Locked design (SL4/R4 (post promotion questions)); `skills/spec/templates/root.md` › `## Open questions`; `skills/spec/stages/plan.md`; `skills/spec/stages/implement.md` › Locked design; `skills/spec/stages/tech-specs.md` › Locked design

- After Design locks, new product or behaviour questions MUST go under root `## Open questions` (see G4 (post-lock homes), D1 (question homes)).
- New technical or phase-blocking questions MUST go under Tech `## Open questions`, not the root, and MUST NOT unlock Design on the routine path.
- Locked Design MUST NOT gain new Q items on the routine path.

### Data shapes

### Design open question

**Lands in:** `skills/spec/templates/design.md` › `## Open questions` — reshape

Product or behaviour fork. No phase Blocks field (see G1 (design meaning)).

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| Priority | `high` or `—` | yes | `high` when answer changes later docs | author |
| Owner | string | yes | person or role | author |
| Options | list | no | closed choices when useful | author |

### Tech open question

**Lands in:** `skills/spec/templates/tech.md` › new `## Open questions` — new section

Blocks-style item for implement and plan gates (see G2 (tech meaning)).

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| Priority | `high` or `—` | yes | `high` when answer changes tech or phases | author |
| Blocks | phase id, gate, or `—` | yes | names phase or gate, or `—` | author |
| Owner | string | yes | person or role | author |
| Options | list | no | closed choices when useful | author |

### Root open question

**Lands in:** `skills/spec/templates/root.md` › `## Open questions` — reshape guidance

Post-lock product or behaviour fork. MAY carry Blocks when that product fork stops a phase or gate.

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| Question | string | yes | one-line ask | author |
| Priority | `high` or `—` | yes | same rule as Design | author |
| Blocks | phase id, gate, or `—` | yes | implement still scans this field | author |

## SL1 (design product questions)

Owns Design Open questions meaning and the create-time shape. Leaves Tech Blocks and promote confirm to other slices.

### Rules

#### SL1/R1 (design product only)

**Lands in:** `skills/spec/templates/design.md` › `## Open questions`; `skills/spec/stages/create-spec.md` › Writing; `skills/spec/SKILL.md` › Spec docs › IDs; `skills/spec/design-quality.md` › Ready to implement

- Design Open questions MUST record product or behaviour forks only (see G1 (design meaning)).
- Design Open questions MUST NOT carry a **Blocks** field for phase or gate blockers.
- Create guidance MUST stop telling authors to put phase Blocks on Design Q items.
- `design-quality.md` MUST NOT require Design Q items to set **Blocks** for implement readiness. That check moves to Tech Open questions (see SL2/R4 (phase one blocks)).

> **Agent — Preserve:** Quiet Design rules stay. Omit `## Open questions` when empty. A long Design list remains normal.

## SL2 (tech blocks questions)

Owns Tech Open questions, the implement Blocks scan, and where technical questions land after lock.

### Rules

#### SL2/R1 (tech may hold questions)

**Lands in:** `skills/spec/templates/tech.md`; `skills/spec/stages/tech-specs.md` › Writing; `skills/spec/SKILL.md` › Spec docs

- `<slug>.tech.md` MUST allow an optional `## Open questions` section.
- Tech promote MUST omit that section when empty.
- Skill prose MUST NOT forbid an Open questions section on Tech.
- Tech Open questions MUST use the Blocks-style fields in Shared › Tech open question (see G2 (tech meaning)).

#### SL2/R2 (discover to tech)

**Lands in:** `skills/spec/stages/tech-specs.md` › Close to the code; `skills/spec/stages/plan.md`; `skills/spec/stages/implement.md` › Locked design

- When work after Design lock discovers a technical or phase-blocking gap, the agent MUST record it under Tech Open questions.
- Product or behaviour gaps after lock MUST still go under root `## Open questions` (see Shared/R3 (post-lock product root)).
- Agents MUST NOT fill the gap by guessing in Tech Rules.

> **Agent — Preserve:** Pre-lock product forks still land on Design Open questions until Progress leaves `design`.

#### SL2/R3 (blocks scan homes)

**Lands in:** `skills/spec/stages/implement.md` › Preconditions step 3; Phase selection step 4; `skills/spec/SKILL.md` › Read only what this turn needs; `skills/spec/analysis-checklist.md` › Open vs blocker

- Before starting a phase, implement MUST scan Tech Open questions (when present) and root `## Open questions` (when present) for an unresolved **Blocks** line naming that phase or a gate the unit would cross.
- Implement MUST NOT treat Design Open questions as phase Blocks by default (see G2 (tech meaning)).
- Default implement read set MUST name the Tech (+ root) Blocks scan, not Design Open questions, for that gate.
- Open Design only when Read first, Covers, scenario Trace, or an explicit cite requires it — not for the Blocks scan alone.

#### SL2/R4 (phase one blocks)

**Lands in:** `skills/spec/design-quality.md` › Ready to implement; `skills/spec/stages/plan.md` › Pre-flight / ready checks

- A Tech (or root) Q item MAY remain only when its **Blocks** line does not include phase 1.
- Plan ready checks that today look at Design **Blocks** MUST look at Tech Open questions (and root when present) instead.

### Flows or states

| From | Event | Guard | To | Side effect |
| ---- | ----- | ----- | -- | ----------- |
| Phase ready | Start phase | Tech or root Q Blocks this phase | Stop | Name the Q; do not start |
| Phase ready | Start phase | No matching Blocks | Started | Continue phase |
| Gap found post-lock | Record Q | Technical or phase blocker | Tech Open questions | Continue numbering |
| Gap found post-lock | Record Q | Product or behaviour fork | Root Open questions | Continue numbering |

## SL3 (promote soft confirm)

Owns the soft confirm when Design still has open product questions at tech promote.

### Rules

#### SL3/R1 (list and ask)

**Lands in:** `skills/spec/stages/tech-specs.md` › Preconditions; Propose / Wait steps

- Promote to tech MAY run while Design still has open questions (see D2 (soft promote), G3 (promote confirm)).
- When any Design Open question remains, the agent MUST list each remaining `Qn (short name)` with its one-line ask before writing Tech or changing root `progress` / `tech`.
- The agent MUST ask the author to confirm they still want to promote (Fixed-choice asks when available; lettered chat otherwise).
- Without that explicit confirm, promote MUST stop. A silent continue is a defect.
- The default nudge SHOULD remain: answer Design questions first when practical.

#### SL3/R2 (confirm then write)

**Lands in:** `skills/spec/stages/tech-specs.md` › Emit after settlement

- After confirm (or when Design has no open questions), promote continues with today’s emit path.
- Confirm MUST NOT invent answers to the listed Design questions.

### Flows or states

| From | Event | Guard | To | Side effect |
| ---- | ----- | ----- | -- | ----------- |
| Promote asked | Scan Design Qs | None open | Propose / emit path | No soft-confirm ask |
| Promote asked | Scan Design Qs | Any open | Wait for confirm | List Qs; ask proceed? |
| Soft confirm | Author confirms | Explicit go-ahead | Propose / emit path | Design Qs stay open |
| Soft confirm | Author refuses or ignores | No go-ahead | Stop | No Tech write; Progress unchanged |

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Open Design Qs and no confirm | reject promote write | `stages/tech-specs.md` › Preconditions / Wait |
| Author confirms with Qs still open | allow | `stages/tech-specs.md` › Emit after settlement |
