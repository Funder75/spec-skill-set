# Vertical technical spec — business logic

> Created because: multi-step promote/plan/implement workflows plus slicing, additive-rule, and scoped-ID invariants beyond Design goals

Rules for **vertical-tech-spec**. [vertical-tech-spec.spec.md](./vertical-tech-spec.spec.md) owns scope, non-goals, glossary, journeys, and decisions; cite them in full form (`see D3 (slice naming and ids)`). Do not restate those Design-owned facts here. Paths land under gate [Code scope](./vertical-tech-spec.gate.md#code-scope).

## TL;DR

- Promote proposes `tech` + `ui` Present? only, then slices with cohesion tests and Bad slice smells before plan.
- Rules stay additive with scoped IDs; plans use slices as inputs (combine by default; dotted sub-phases when one slice splits).
- Historical `.logic.md` / `.contracts.md` / `.data.md` stay dual-readable; new work emits `<slug>.tech.md`.

## Rules

### R1 (tech emit bar)

**Lands in:** `skills/spec/stages/tech-specs.md` › Sibling emit bar

- Promote MUST offer Present? for `tech` and `ui` only on new gates (see G5 (workflow and role migration)).
- Emit `<slug>.tech.md` when Design needs about three or more additive rules, a multi-step workflow, non-obvious state transitions, **or** types / API / persistence detail beyond Design (see D9 (keep emit threshold)).
- Fold or mark `not needed` when Design already holds the full technical surface.
- UI emit bar and fold-by-default stay as today; this feature MUST NOT redesign `templates/ui.md` (see D6 (defer ui template)).

> **Agent — Preserve:** Historical three-row Present? tables (`logic` / `contracts` / `ui`) on untouched gates MUST remain valid without rewrite.

### R2 (present settlement)

**Lands in:** `skills/spec/stages/tech-specs.md` › Propose Present?; `skills/spec/templates/gate.md` › Present?

- Promote MUST propose concrete Present? rows with emit-bar reasons, wait for approve or edit, then emit or fold exactly per settled tokens.
- New gate Present? Doc column values MUST be `tech` and `ui` (not `logic` / `contracts`).
- Folded tech MUST point at Design **Technical notes › Technical** (or equal), not a Rules/Contracts split.
- Create lean-packet Present? and folded-notes wording MUST use the same `tech` + `ui` pair (`skills/spec/stages/create-spec.md`).

### R3 (four cohesion tests)

**Lands in:** `skills/spec/stages/tech-specs.md` › slicing methodology; `skills/spec/templates/tech.md` author notes

When Present? `tech` is `yes` and the surface splits beyond one concern, the author MUST pick slice boundaries that pass all four tests (see G2 (slicing methodology)):

1. **Reason-to-change locality** — one primary reason the slice would change.
2. **Data or lifecycle ownership** — one clear owner for the local shapes and state.
3. **One-sentence boundary** — a short boundary sentence with no unrelated extras.
4. **Independent readability** — **Shared** plus that single slice is enough to implement the capability.

### R4 (shared promotion)

**Lands in:** `skills/spec/stages/tech-specs.md`; `skills/spec/templates/tech.md`

- A type, helper, state atom, storage key, or invariant MUST stay inside one slice until a second slice depends on it.
- Only then MUST it move to **Shared / Generalised**.
- **Shared** MUST be omitted when empty.
- Single-concern features MUST collapse to one flat vertical document (no forced `SL` wrappers).

### R5 (slice antipatterns)

**Lands in:** `skills/spec/stages/tech-specs.md`; `skills/spec/analysis-checklist.md`

Authors and promote agents MUST NOT:

- Slice one-for-one by Design goals.
- Slice one-for-one by source file path.
- Slice by horizontal technical layers (rules vs types vs storage).

When a feature splits beyond a single slice, authors SHOULD land about two to six slices.

### R6 (bad slice smells)

**Lands in:** `skills/spec/stages/tech-specs.md`; `skills/spec/analysis-checklist.md`

Before finishing tech review, the author MUST check **Bad slice smells** and SHOULD fix boundaries when any fire (see G2 (slicing methodology)):

- Chatty cross-slice citations.
- **Shared** larger than about half the tech document.
- A god slice combining unrelated boundaries.
- An empty goal-wrapper slice.
- More than six slices.

Audit MUST flag unresolved smells as Warnings. Plan MUST NOT hard-block on a smell. An author who keeps a smell after review leaves the structure as-is; audit still reports it.

### R7 (additive rules only)

**Lands in:** `skills/spec/stages/tech-specs.md`; `skills/spec/writing-style.md`; `skills/spec/analysis-checklist.md`

- Design goals are already binding. Tech MUST NOT create a rule or wrapper slice solely to reword a goal or to attach file paths (see D4 (additive rules only)).
- A rule that elaborates a goal MUST use a refinement pointer (`see G<n> (short name)`) and state only the technical delta (invariants, precedence, calculations, concurrency or ordering, state guards, non-obvious edges).
- Slices with no additive domain invariants MUST omit Rules entirely.

### R8 (scoped rule ids)

**Lands in:** `skills/spec/SKILL.md` › IDs; `skills/spec/writing-style.md`; `skills/spec/scripts/validate`

- Multi-slice tech MUST define slice headings as `SL<n> (short name)` onward.
- Slice-local rules MUST use `SL<n>/R<m> (short name)` onward.
- Shared rules MUST use `Shared/R<m> (short name)` onward.
- Flat `R<m> (short name)` MUST remain valid for collapsed single-slice tech, folded Technical notes, and historical `.logic.md`.
- Every citation MUST use the full form, including citations that stay inside the owning slice. A bare compound or flat rule token without its short name is a defect.
- Different slices MAY each start their local rule sequence at one without a reuse error, because the compound ID is the identity.

### R9 (phases from slices)

**Lands in:** `skills/spec/stages/plan.md`; `skills/spec/design-quality.md`

- Plan MUST treat slices as planning inputs when `<slug>.tech.md` is present with Vertical Slices (or a flat single-slice body). Historical `.logic.md` / `.contracts.md`, folded tech, and Present? `not needed` keep today’s plan invent rules (see D8 (convert on consent)).
- Plan MUST NOT force one phase per slice (see D10 (slice phase cardinality)). Phase sizing wins: combine small or coupled slices by default.
- Split work only for verification or human-close boundaries. When one slice needs more than one session, use dotted sub-phase ids `N.M` (for example `1.1`, `1.2`) that still Cover that slice.
- **Shared** MUST land with the first phase that exercises it. Plan MUST NOT invent an unverifiable Shared-only / types-only phase.
- Phase **Goal** MUST state the concrete delivery increment. It MUST NOT paraphrase Design goals or tech rules.
- Phase **Covers** MUST cite Design goals for product outcomes plus slices and additive rules.
- Phase **Approach** MUST focus on per-file wiring and one-line full-ID reminders. It MUST NOT re-paste shapes owned by the cited slice.

### R10 (contiguous read first)

**Lands in:** `skills/spec/stages/plan.md`; `skills/spec/stages/implement.md`; `skills/spec/templates/implementation-plan.md`

- When sliced or flat vertical tech is present, phase **Read first** MUST link whole contiguous slices (**Shared** when needed, plus the target slice or slices).
- Serial implement MUST prefer inclusive line ranges for those linked sections over scattered section anchors.
- JIT reminders MUST cite full scoped identifiers.
- Historical or folded tech keeps today’s Read first guidance until converted.

### R11 (crosscut to gates)

**Lands in:** `skills/spec/stages/plan.md` › Pre-flight collect; `skills/spec/design-quality.md`

- When tech has **Cross-cutting boundaries and rollout**, those items MUST feed plan Pre-flight, Ask-before, Close `human`, or Gates as appropriate.
- Every cross-cutting migration, secret, authentication, or stored-data boundary MUST map to at least one Pre-flight row, ask-before stop, or human gate. A Pre-flight note MUST NOT replace a required human Close or Gates owner for those boundary kinds.
- Design-quality and audit readiness checks MUST verify slice coverage (every slice in ≥1 phase or dotted sub-phase) and that cross-cutting map — only when sliced vertical tech is present.
- Historical, folded, or flat-without-footer tech keeps today’s Pre-flight and Close rules.

### R12 (no tech chrome)

**Lands in:** `skills/spec/templates/tech.md`; `skills/spec/stages/tech-specs.md`

- Emitted `<slug>.tech.md` MUST NOT require a top TL;DR summary block or an emitted `> Created because:` callout (see D5 (drop tech chrome)).
- Emit-bar reasoning stays in the promote chat proposal and the gate Present? Reason column.
- UI sibling emit MAY keep today’s opener conventions until D6 (defer ui template) ships separately.
- Promote guidance that still requires Created because / TL;DR MUST scope those requirements to UI (or drop them for tech).

### R13 (historical dual-read)

**Lands in:** `skills/spec/SKILL.md` › Spec docs; `skills/spec/scripts/validate`; `skills/spec/analysis-checklist.md`; `skills/spec/stages/tech-specs.md`

- New work MUST emit `<slug>.tech.md` (when Present? `tech` is `yes`) and MUST NOT emit new `.logic.md` / `.contracts.md` seeds.
- Existing and archived folders that already carry `.logic.md`, `.contracts.md`, or `.data.md` MUST remain readable and valid without auto-migration (see D8 (convert on consent)).
- A folder MUST NOT mix `<slug>.tech.md` with `<slug>.logic.md` or `<slug>.contracts.md`. Convert replaces the historical siblings in the same author-approved session, or leaves them unchanged.
- New gates MUST NOT mix `tech` Present? rows with `logic` / `contracts` rows. Historical three-row Present? tables stay valid until convert.
- Convert runs only on explicit author consent during promote or update — never as a silent side effect of an unrelated touch.
- Validate and audit MUST keep compatibility checks for historical siblings.
- Stages MUST NOT corpus-rewrite untouched folders to the vertical shape.

### R14 (retire horizontal seeds)

**Lands in:** `skills/spec/templates/business-logic.md`; `skills/spec/templates/contracts.md`

- After the unified `templates/tech.md` lands, promote MUST start tech emits from that seed only.
- `templates/business-logic.md` and `templates/contracts.md` MUST be removed from the skill tree (see D1 (unified tech doc)).
- Stage paths that pointed at those seeds MUST point at `templates/tech.md` instead.
- Historical folders keep their already-emitted siblings; they do not need the retired seeds unless the author converts (see D8 (convert on consent)).

### R15 (id rename on restructure)

**Lands in:** `skills/spec/stages/tech-specs.md`; `skills/spec/writing-style.md`; `skills/spec/scripts/validate`

- Promoting a local rule into **Shared**, splitting flat tech into slices, or merging slices MUST rename affected rule ids to the correct flat, `SL…/R…`, or `Shared/R…` form in the same session.
- The same session MUST update every citation in the folder (Design, tech, plan, Close-out). Search the old full form before finishing.
- Citations inside a slice MUST still use the compound full form after the rename.
- Folding or unfolding without changing id scope MAY keep existing ids.

## Workflows

### Promote Design to vertical tech

```mermaid
sequenceDiagram
    participant Author
    participant Promote as tech-specs.md
    participant Gate as slug.gate.md
    participant Tech as slug.tech.md

    Author->>Promote: promote to tech specs
    Promote->>Author: propose Present? tech + ui
    Author->>Promote: approve or edit
    Promote->>Tech: emit or fold per Present?
    Promote->>Author: cohesion tests + Bad slice smells
    Author->>Tech: fix boundaries if needed
    Promote->>Gate: progress tech + Present? + Flow
```

1. Analyse Design against the tech / ui emit bar — `skills/spec/stages/tech-specs.md`.
2. Propose Present? with reasons; wait for settle — same stage › Propose Present?.
3. Emit, fold, or skip exactly per settled rows; open `<slug>.tech.md` from `templates/tech.md` when `yes`.
4. Decompose with R3 (four cohesion tests) and R4 (shared promotion); run R6 (bad slice smells).
5. Refresh gate Present?, Flow, and `progress: tech` — no Phases yet.

### Plan phases from slices

1. If vertical tech with slices (or flat body) is present, map slices to phases — `skills/spec/stages/plan.md`. Otherwise keep today’s invent rules (R9 (phases from slices)).
2. Combine small or coupled slices by default. Split one slice into `1.1` / `1.2` only when verify or human-close needs it (R9 (phases from slices), D10 (slice phase cardinality)).
3. Attach **Shared** to the first phase that uses it (R9 (phases from slices)).
4. Scan **Cross-cutting boundaries and rollout** into Pre-flight / human Close (R11 (crosscut to gates)).
5. Write delivery-increment Goal, Covers, contiguous Read first, and wiring-only Approach (R9 (phases from slices), R10 (contiguous read first)).

### Serial implement via contiguous slices

1. Resolve inclusive line ranges for linked **Shared** + target slices — `skills/spec/stages/implement.md` › Phase brief.
2. Compile JIT bullets with full scoped IDs (R8 (scoped rule ids), R10 (contiguous read first)).
3. Worker reads only those ranges and follows phase Approach / Done when / Gates.

## Conditions and error cases

| Rule | Condition | Behaviour | Handled by | User message |
| ---- | --------- | --------- | ---------- | ------------ |
| R1 (tech emit bar) | Thin change already fully stated in Design | Present? `tech` → fold or `not needed` | `stages/tech-specs.md` | — |
| R5 (slice antipatterns) | Draft slices mirror goals or files 1:1 | Reject; re-slice before settle | promote author + audit | — |
| R6 (bad slice smells) | Shared dominates or cross-cites are chatty | Prefer fix; audit Warning if kept | promote + `analysis-checklist.md` | — |
| R7 (additive rules only) | Rule only rewords a Design goal | Drop the rule; cite the goal from plan/Covers | promote + audit | — |
| R8 (scoped rule ids) | Bare compound id or conflicting short names | Validate fails bare form; compound ids stay unique | `scripts/validate` | — |
| R9 (phases from slices) | Plan opens with Shared-only phase | Reject as unverifiable | `stages/plan.md` + design-quality | — |
| R13 (historical dual-read) | Folder still has `.logic.md` / `.contracts.md` | Accept; convert only on consent | validate + stages | — |
| R15 (id rename on restructure) | Flat → sliced without citation sweep | Incomplete; finish rename + cite update | promote + writing-style | — |

## Interactions with existing domain

- **Present? tokens** (`skills/spec/SKILL.md` › Present?): `yes` / `folded → …` / `not needed` / `pending` stay; only Doc-column roles change for new gates.
- **Cite-once and agent-note tiers** (`skills/spec/writing-style.md`): still apply inside slices; scoped IDs extend citation forms.
- **Progressive gate Phases** (`skills/spec/templates/gate.md`): unchanged — tech promote still MUST NOT invent Phases. Dotted sub-phase ids are plan-or-later only.
- **UI sibling** (`skills/spec/templates/ui.md`): remains a separate optional emit; vertical tech does not absorb UI binding tables.
