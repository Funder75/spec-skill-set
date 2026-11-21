---
work_item: n/a
tracker_spec_url: n/a
epic: workflow-template-redesign
---

# Stakeholder-first Design gate

**Progress:** archived
**Depth:** standard
**Kind:** feature
**Depends on:** —

## TL;DR

- **What:** Reshape the Design template and create stage so non-technicals skim scope, journeys, and UI intent first — including optional wireframes in Design
- **Why:** Today one document mixes stakeholder decisions with agent routing and implementer paths; UI visuals land at inconsistent gates
- **v1 includes:** Stakeholder skim path in the Design template; create-spec guidance (including reversing “no wireframes in Design” for simple wires); Chalk offer that writes a companion file Design only refers to; writing-style reader update for Design; gate rules below (no Progress/Depth in Design; sidecar only from Tech promote)
- **v1 excludes:** Tech sibling keep/slim/drop (S2 (tech portfolio)); cross-template lean / cite-once surgery (S3 (lean structure)); Depth removal (S4 (promotion contract)); plan template changes; making wireframes binding; phase status in the sidecar

## Doc index

| Doc | Read for | Present? |
| --- | -------- | -------- |
| This file (`stakeholder-first-design-gate.spec.md`) | Scope, goals, journeys, constraints, work split | yes |
| [stakeholder-first-design-gate.logic.md](./stakeholder-first-design-gate.logic.md) | Rules, workflows, state transitions | yes |
| stakeholder-first-design-gate.contracts.md | Types, API contracts, state ownership, storage | folded → [Technical notes › Contracts](#contracts) |
| stakeholder-first-design-gate.ui.md | Layout, interaction, states, copy | not needed |
| [stakeholder-first-design-gate.plan.md](./stakeholder-first-design-gate.plan.md) | Phases and phase status | yes |

## Source

> `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md` › S1 (stakeholder design). Chat settled lean Design (shape A), epic+feature wires, no sidecar before Tech, Kind and epic as plain text in Design, Progress only in sidecar from promote, Depth deferred to S4 (promotion contract).

## Problem and current behaviour

**In short:** Design is still a mixed human-and-agent packet. Prior lite and stop-reduction work did not make it stakeholder-primary.

- **Mixed jobs.** `<slug>.spec.md` holds stakeholder scope, Progress/Depth/Kind, Doc index, work split, and early implementer notes in one skim.
- **Developer reader.** `writing-style.md` addresses a developer, not a PM or designer.
- **Wires blocked in Design.** Create-spec forbids wireframes in Design and pushes visuals toward Tech / `ui.md`.
- **Prior gaps.** `reduce-spec-bloat` shortened lite skim but kept agent scaffolding. `fewer-human-stops` cut implement stops. Neither made Design stakeholder-first.

| Path | What it does today |
| ---- | ------------------ |
| `skills/spec/templates/spec.md` | Design opens with Progress, Depth, Kind, Doc index |
| `skills/spec/stages/create-spec.md` | Forbids wireframes in Design body |
| `skills/spec/writing-style.md` | Reader = developer |
| `skills/spec/SKILL.md` | Stage detection reads Progress from Design body |
| `spec_docs/archive/reduce-spec-bloat/` | Lite skim; scaffolding may remain |
| `spec_docs/archive/fewer-human-stops/` | Fewer implement human stops |

## Goals and acceptance criteria

### G1 (stakeholder accept) — Non-technicals can accept Design alone

Source: workflow-template-redesign › S1 (stakeholder design)

- A product owner, designer, or PM can accept scope, journeys, and UI intent (including optional wires) from the Design artifact alone.
- That review does not require reading logic, contracts, or the plan.

### G2 (create emit) — Create emits a stakeholder skim

Source: workflow-template-redesign › S1 (stakeholder design)

- Create-spec emits a Design file whose primary skim matches the non-technical audience.
- Agent gate fields are not part of that primary skim before Tech promote.

### G3 (wire placement) — Simple wires inline; companions are references

Source: workflow-template-redesign › S1 (stakeholder design)

- Simple wireframes (ASCII / markdown layout) may appear inline in Design when UI-shaped.
- Chalk HTML, images, and Figma (or equal) stay companion files or links; Design only refers to them.
- Wireframes stay optional and non-binding. They are not a separate spec sibling.

### G4 (writing audience) — Design writing style is not developer-only

Source: workflow-template-redesign › S1 (stakeholder design)

- Writing-style guidance for Design assumes a non-technical primary reader (with developers as secondary).
- Create and template author notes match that reader for Design.

## Non-goals

- Tech sibling keep / slim / merge / drop (S2 (tech portfolio)) (later).
- Cross-template cite-once / section-order surgery (S3 (lean structure)) (later).
- Removing Depth from the recommended model and Present? emit contract (S4 (promotion contract)) (later).
- Plan template changes, land-in paths, or phase-packet lean (S8 (code-close plan), S9 (lean handoff)) (later).
- Moving phase status out of the plan into the sidecar (D11 (phase status stays)).
- A third “pre-tech” file between Design and Tech (D1 (lean design file)).
- Making wireframes binding or a sibling role.
- Rewriting historical folders in corpus repos to the new lean shape.
- Changing Linear foreign-key storage beyond leaving tracker ids in YAML for agents (D10 (linear yaml)).

## Users and context

- **Primary user:** Product owner, designer, or PM accepting Design before Tech
- **When:** After create (or edit) of Design, before promote to tech specs
- **Who may do this:** Spec authors and stakeholders reviewing Design in the repo

## User journeys

### Accept Design without Tech

Starting point: A non-technical reviewer opens the Design file for a feature or UI-shaped epic.

1. They read TL;DR, problem, goals, journeys, and UI intent (including optional inline wire or companion link).
2. They do not need Progress, Depth, Doc index, or implementer path lists to decide.
3. They accept or request changes on Design alone.

End state: Design is accepted as the baseline. Tech has not started.

Goes wrong when:

- Agent scaffolding sits above stakeholder content — fails G1 (stakeholder accept), G2 (create emit).
- Layout intent is missing until Tech — fails G3 (wire placement).

Covers: G1 (stakeholder accept), G3 (wire placement), G4 (writing audience)

### Author creates Design with optional wire

Starting point: An author runs create for a feature (or creates a child from an epic) that has UI.

1. Create emits lean Design with Kind (and epic link when applicable) as plain body text.
2. For simple layout, they may write an inline wire in Design. For Chalk / image / Figma, create may offer a companion; Design only points at it.
3. No sidecar and no Progress/Depth lines exist yet. Stages treat the folder as design until promote.

End state: Design is ready for stakeholder review. Gate state for Tech does not exist yet.

Goes wrong when:

- Create still forbids simple wires in Design — fails G3 (wire placement).
- Create writes Progress/Depth/Doc index into the human skim — fails G2 (create emit).

Covers: G2 (create emit), G3 (wire placement)

## Constraints

- **Preserve:** One Spec skill; Design fairly readonly after Tech promote; plan remains phase-status authority; no surprise SCM from this folder; epic Status on suggested-spec sections unchanged by this child’s content rules
- **i18n:** n/a
- **Accessibility:** n/a — skill docs, not product UI
- **Security:** n/a — never write secrets into Design, sidecar, or Linear
- **Performance:** n/a

## Notes

- **This folder still uses today’s skill shape.** Until this child is implemented, *this* `stakeholder-first-design-gate.spec.md` keeps current Progress/Depth/Doc index lines. The goals describe the *target* Design emit.
- **Prior work.** Cite `reduce-spec-bloat` and `fewer-human-stops` when explaining what remains missing; do not re-litigate their lite skim or stop cuts.

## Concerns

- **Depth still exists in the skill until S4 (promotion contract).** This child must not put Depth on Design; when the gate exists, Depth may live on the gate body until S4 (promotion contract) removes it. Pre-Tech there is no gate, so stages cannot rely on Depth before promote. See D5 (no depth on design), D13 (depth on gate), and non-goals.
- **Sidecar name settled.** Promote writes `<slug>.gate.md` (D12 (gate filename)).
- **Doc index / Present? after lean Design.** Design omits Doc index before Tech. The gate omits Doc index / Present? until S4 (promotion contract) (D14 (omit present until s4)); agents list the folder.

## Proposed solution

Keep `<slug>.spec.md` as the Design overview file (no rename, no third pre-tech doc). Make its body stakeholder-lean: scope, goals, journeys, UI intent, optional wires. Put Kind and epic link in the Design body as plain text (not frontmatter). Do not put Progress or Depth on Design.

Do not create a sidecar before Tech. Stages infer design when Design exists and no gate sidecar exists. At Tech promote, create the sidecar with Kind, epic link (when applicable), Progress starting at `tech`, and Depth (until S4 (promotion contract)). Omit Doc index / Present? from the gate until S4 (promotion contract). Design does not change after that. Kind and epic may be duplicated on Design and sidecar; that redundancy is accepted so Design can stay readonly while agents read the sidecar.

Update create-spec so simple wires may live inline in Design, and Chalk/image/Figma remain companions Design only refers to. Point writing-style’s Design reader at non-technicals first. Leave tech portfolio, cite-once, Depth removal, and plan shape to later suggested specs.

### Capabilities (v1)

- **Lean Design body.** Stakeholder skim without Progress, Depth, or Doc index before Tech.
- **Promote-time sidecar.** First folder-gate file appears at Tech promote.
- **Optional Design wires.** Inline simple wires; external visuals by reference only.

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| `skills/spec/templates/spec.md` | templates | Stakeholder section order; Kind/epic body lines; drop Progress/Depth/Doc index from Design emit |
| `skills/spec/templates/epic.md` | templates | Optional short layout/wire or companion ref when UI-shaped |
| `skills/spec/stages/create-spec.md` | stages | Lean emit; wire rules; no sidecar before Tech |
| `skills/spec/stages/tech-specs.md` | stages | Create `<slug>.gate.md` with Kind, epic, Progress at promote |
| `skills/spec/writing-style.md` | docs | Design reader = non-technical first |
| `skills/spec/SKILL.md` | skill | Stage detection: infer design; read sidecar after promote |
| `skills/spec/scripts/validate` | tooling | Validate lean Design + sidecar rules when implemented |

## Work split

1. **Design template and writing style.** Covers G1 (stakeholder accept), G4 (writing audience). Outcome: template and writing-style define the stakeholder skim and Kind/epic body lines. Main surface: templates and writing-style.
2. **Create-spec emit and wires.** Covers G2 (create emit), G3 (wire placement). Outcome: create writes lean Design; simple wires allowed; companions by reference; no pre-Tech sidecar. Main surface: create-spec.
3. **Promote sidecar and stage detection.** Covers G2 (create emit). Outcome: promote creates sidecar with Kind, epic, Progress, Depth; no Doc index / Present? until S4 (promotion contract); stages infer design until then. Main surface: tech-specs and SKILL stage detection.

## Glossary

- **Design:** The stakeholder-facing overview file (`<slug>.spec.md` under the target model). Not the gate sidecar.
- **Sidecar:** Agent-only folder-gate file `<slug>.gate.md` created at Tech promote (D12 (gate filename)). Holds Kind, epic link when applicable, Progress, and Depth until S4 (promotion contract) (D13 (depth on gate)). Not for phase status or Doc index / Present? until S4 (promotion contract) (D14 (omit present until s4)).
- **Simple wire:** ASCII or markdown layout sketch inline in Design. Advisory.
- **Companion visual:** Chalk HTML, image, or Figma (or equal) file or link. Design refers to it; it is not a spec sibling.

## Decisions

### D1 (lean design file) — Keep lean `.spec.md`; no third pre-tech file

- **Date:** 2026-11-21 · **Area:** file shape
- **Why:** Old Design mixed three jobs; splitting stakeholder Design from gate state is enough without a new pre-promote sibling.
- **Rejected:** Rename to `.design.md` in this child; new pre-tech sibling; no Design file until Tech

### D2 (no sidecar before tech) — No gate sidecar until Tech promote

- **Date:** 2026-11-21 · **Area:** gates
- **Why:** Progress is unnecessary before Tech; folder shape can mean design. Non-tech docs stay lean.
- **Rejected:** Sidecar at create with Progress: design; sidecar for Kind/Depth only before promote

### D3 (kind epic body) — Kind and epic link are plain text in Design

- **Date:** 2026-11-21 · **Area:** Design body
- **Why:** Humans and agents can read them without YAML; they should not change after accept.
- **Rejected:** Kind/epic only in frontmatter; Kind/epic only in sidecar

### D4 (promote sidecar) — At Tech promote, create sidecar with Kind, epic, Progress, Depth

- **Date:** 2026-11-21 · **Area:** promote
- **Why:** Agents need durable folder gate from Tech onward; Design stays readonly (workflow-template-review D9 (design readonly after promote)). Depth on the gate body until S4 (promotion contract) (D13 (depth on gate)); Doc index / Present? omitted until S4 (promotion contract) (D14 (omit present until s4)).
- **Rejected:** Writing Progress back into Design at promote; sidecar only until plan exists

### D5 (no depth on design) — Design never carries Depth; Depth removal is S4 (promotion contract)

- **Date:** 2026-11-21 · **Area:** Depth
- **Why:** Author does not need Depth on Design; S4 (promotion contract) removes Depth from the model.
- **Rejected:** Depth body line on Design; inventing Present? emit rules in this child

### D6 (wire epic and feature) — Optional wires on epic and feature when UI-shaped

- **Date:** 2026-11-21 · **Area:** wireframes
- **Why:** Epic may need a short layout note; feature Design still owns detailed UI intent.
- **Rejected:** Feature Design only for all wires

### D7 (redundancy ok) — Kind and epic may appear on Design and sidecar

- **Date:** 2026-11-21 · **Area:** promote
- **Why:** Design does not change after promote; values should stay stable if the process is followed.
- **Rejected:** Stripping Kind/epic from Design at promote

### D8 (gate only) — Sidecar is folder gate only; phase status stays in the plan

- **Date:** 2026-11-21 · **Area:** plan
- **Why:** Different questions; moving phase status belongs with plan redesign later.
- **Rejected:** Sidecar owns phase status in this child

### D10 (linear yaml) — Tracker foreign keys may stay YAML for agents

- **Date:** 2026-11-21 · **Area:** Linear
- **Why:** Not part of the human Design skim; keep agent sync keys out of stakeholder prose unless a later change says otherwise.

### D11 (phase status stays) — Phase status remains in the plan

- **Date:** 2026-11-21 · **Area:** plan
- **Why:** Same as D8 (gate only); named for citations from non-goals.

### D12 (gate filename) — Sidecar is `<slug>.gate.md` next to Design

- **Date:** 2026-11-21 · **Area:** gates
- **Why:** Matches the slug-prefixed sibling pattern (`<slug>.logic.md`, etc.); one fixed basename would collide less with naming conventions elsewhere but loses the slug cue in multi-folder greps.
- **Rejected:** Fixed basename `gate.md` (or similar); other names

### D13 (depth on gate) — Depth lives on the gate body until S4 (promotion contract)

- **Date:** 2026-11-21 · **Area:** Depth
- **Why:** Design must stay Depth-free (D5 (no depth on design)); the gate is the only durable home after promote. There is no gate before Tech, so stages cannot use Depth for pre-promote work anyway; S4 (promotion contract) removes Depth.
- **Rejected:** Frontmatter only; chat/session only until promote; Depth line on Design; inventing a pre-Tech Depth store

### D14 (omit present until s4) — Gate omits Doc index / Present? until S4 (promotion contract)

- **Date:** 2026-11-21 · **Area:** gates
- **Why:** Lean Design already drops Doc index; inventing Present? on the gate before the promotion contract is premature. Agents list the folder until S4 (promotion contract).
- **Rejected:** Gate gets Doc index at promote; Design gains Doc index only at promote (conflicts with Design readonly)

## Open questions

None.

## Technical notes (folded)

### Contracts

**In short:** The only new durable shape is `<slug>.gate.md`. No product API or database.

Fields on first create at Tech promote (see D4 (promote sidecar), D12 (gate filename)):

| Field | Form | Notes |
| ----- | ---- | ----- |
| Kind | `**Kind:** feature\|bugfix` | Copied from Design |
| epic | plain body line, or omit | When the folder is a child |
| Progress | `**Progress:** tech` | Later gates update this file only |
| Depth | `**Depth:** lite\|standard\|full` | Until S4 (promotion contract) removes it (D13 (depth on gate)) |

- **No phase status** on the gate (D8 (gate only), D11 (phase status stays)).
- **No Doc index / Present?** on the gate until S4 (promotion contract) (D14 (omit present until s4)).
- **No new template seed required in v1** unless implement chooses one; promote can write the four lines directly.
- Historical Progress-on-Design folders are out of rewrite scope; compatibility stays a stage/validate concern until a later migration.
