# Vertical technical spec — contracts

> Created because: template zones, Present? schema, compound ID grammar, and role-map filenames beyond Design prose

Types, document contracts, and storage-equivalent shapes for **vertical-tech-spec**. [vertical-tech-spec.spec.md](./vertical-tech-spec.spec.md) owns scope, journeys, and decisions; cite them in full form (`see D2 (vertical slice structure)`). Do not restate those Design-owned facts here. This feature changes skill markdown and the validate shell script — not an app UI library or database (Stack notes placeholders in `spec_docs/README.md` do not apply).

## TL;DR

- New seed `templates/tech.md` emits `<slug>.tech.md` with Shared / Slices / Cross-cutting zones and adaptive collapse.
- New gates use Present? rows `tech` + `ui`; validate accepts compound slice and shared rule IDs plus dotted sub-phase ids.
- Role map and fixtures cover the new sibling while historical `.logic.md` / `.contracts.md` / `.data.md` stay valid.

## Summary of changes

| Layer | Change | Lands in | Persisted? |
| ----- | ------ | -------- | ---------- |
| template seed | Add unified vertical `tech.md` | `skills/spec/templates/tech.md` | no |
| template seeds | Remove logic + contracts seeds | `templates/business-logic.md`, `templates/contracts.md` | no |
| gate Present? | Seed Doc rows `tech`, `ui` | `skills/spec/templates/gate.md` | no |
| Design fold | Technical notes → Technical + UI | `skills/spec/templates/spec.md` | no |
| role map | `.tech.md` + historical dual-read | `skills/spec/SKILL.md` | no |
| ID grammar | Compound slice/shared rule IDs | `skills/spec/scripts/validate` | no |
| phase ids | Accept dotted sub-phases `N.M` | `skills/spec/scripts/validate` | no |
| fixtures | Pass + fail vertical / historical cases | `skills/spec/scripts/fixtures/` | no |
| docs mirrors | Role table + ID examples | `templates/spec-docs-readme.md`, `spec_docs/README.md`, `README.md` | no |

## Existing types reused

| Type | Location | Usage in this feature |
| ---- | -------- | --------------------- |
| Present? tokens | `SKILL.md` › Present? | unchanged: `yes` / `folded → …` / `not needed` / `pending` |
| Progress values | gate frontmatter `progress` | unchanged order; promote still sets `tech` |
| Phase status map | gate `phase_status` | keys may be integer or dotted `N.M` |
| Flat rule ID | `R<m> (short name)` | collapsed tech, folded notes, historical logic |
| Goal / Decision / Q / S IDs | Design / epic | unchanged full-form citations |

## Types and fields

### `TechDocument`

**Lands in:** `skills/spec/templates/tech.md` — new seed; emitted as `<slug>.tech.md`

Binding layout for a promoted vertical tech sibling (see G1 (unified vertical template), D2 (vertical slice structure)).

| Zone | Required when | Contents (omit unused subsections) |
| ---- | ------------- | ---------------------------------- |
| System footprint | ≥2 external / persistence / security / packaging boundaries change | Compact list; each row points at owning slice |
| Shared / Generalised | Any item used by ≥2 slices | Shared rules, shapes, helpers; omit when empty |
| Vertical Slices | Multi-concern feature | One `SL<n> (short name)` section per slice |
| Flat body | Single-concern feature | Same local subsections without `SL` wrappers |
| Cross-cutting boundaries and rollout | Multi-slice schema, security, privileges, secrets, build/packaging, compatibility | Footer; feeds plan Pre-flight / human Close |

**Heading levels (binding):**

- Document title is `#`.
- Zone headings (**Shared / Generalised**, each `## SL<n> (short name)`, **Cross-cutting boundaries and rollout**, and the flat-body top sections) are `##`.
- Inside a slice or flat body, local subsection wrappers (**Rules**, **Shapes**, **Interfaces**, **State or storage**, **Flows or states**, **Errors**) are `###` when present.
- Individual rules are `####` under **Rules** (for example `#### SL<n>/R<m> (short name)` or `#### Shared/R<m> (short name)`).
- Inclusive Read first line ranges start at the slice `##` heading and end at the line before the next `##` zone or slice heading.

**Per-slice (or flat) local subsections** — include only when used:

| Subsection | Binding facts |
| ---------- | ------------- |
| Rules | Additive MUST / MUST NOT / SHOULD only; scoped or flat IDs |
| Shapes | Field tables; advisory code sketch only when table is ambiguous |
| Interfaces | Kind-tagged commands / APIs / messages with payloads |
| State or storage | Local ownership, keys, lifecycle |
| Flows or states | Transitions when non-obvious |
| Errors | Condition → behaviour → handler |

**Opener contract (tech):**

| Element | Required? |
| ------- | --------- |
| Title naming the feature + technical role | yes |
| Link to Design for scope / journeys / decisions | yes |
| Top TL;DR bullet block | no — MUST NOT require (D5 (drop tech chrome)) |
| Emitted `> Created because:` callout | no — MUST NOT require |

```md
# {{Feature title}} — technical

{{Design cite. Zones below adapt: Shared only when needed; slices or flat body; optional Cross-cutting.}}

## Shared / Generalised

### Rules

#### Shared/R<m> (short name)
…

## SL<n> (short name)

### Rules

#### SL<n>/R<m> (short name)
…

### Shapes
…

## Cross-cutting boundaries and rollout
…
```

### `PresentTable`

**Lands in:** `skills/spec/templates/gate.md` › Present?; mirrored in create/tech/plan stage prose

| Field | Type | Required | Validation | Source |
| ---- | ---- | -------- | ---------- | ------ |
| Doc | enum | yes | new gates: `tech` \| `ui` only | template seed |
| Present? | token | yes | `yes` \| `folded → …` \| `not needed` \| `pending` | promote / lean packet |
| Reason | short text | yes | emit-bar clause or fold reason | promote chat |

> **Agent — Preserve:** Gates that already list `logic` / `contracts` / `ui` MUST keep those Doc values. Do not rewrite historical Present? tables during unrelated edits.

### `ScopedRuleId`

**Lands in:** `skills/spec/scripts/validate`; documented in `SKILL.md` / `writing-style.md`

| Form | Pattern (advisory) | Identity key for reuse checks |
| ---- | ------------------ | ----------------------------- |
| Slice heading | `SL<n> (short name)` | `SL<n>` |
| Slice-local rule | `SL<n>/R<m> (short name)` | `SL<n>/R<m>` |
| Shared rule | `Shared/R<m> (short name)` | `Shared/R<m>` |
| Flat rule | `R<m> (short name)` | `R<m>` |

**Validate behaviour (binding):**

- Extract and bare-check compound forms as well as flat `[GRDQS]<n>`.
- Full form still requires `(short name)` after the ID token (including after a compound rule token).
- Reuse-with-different-short-name uses the compound identity, so the same local ordinal in two slices MUST NOT collide.
- Flat `R<m>` reuse across a folder remains a defect when short names differ — unchanged for historical logic and collapsed tech.
- Bare-citation and reuse scans MUST skip fenced code blocks and inline code spans, matching today’s bare-scan fence behaviour and extending it to reuse.
- Same-line full-form leniency applies per identity key: a full-form compound on a line does not excuse a different bare compound or flat token on that line.
- Grammar examples in docs and fixtures MUST use metavariables such as `R<m>` so they are not extracted as live folder IDs.
- Epic suggested-spec and audit finding letters stay out of this compound rule grammar.

### `PhaseId`

**Lands in:** `skills/spec/scripts/validate`; gate Phases / `phase_status`; plan packets

| Form | Pattern | Use |
| ---- | ------- | --- |
| Top-level phase | integer `N` | Default phase id |
| Dotted sub-phase | `N.M` | One slice split across sessions (see D10 (slice phase cardinality)) |

- Gate Phases **Phase** cells and `phase_status` keys MUST accept both forms.
- Acceptance scenarios under a dotted sub-phase use `A` + phase id + `.` + scenario ordinal (for example phase `1.1` → first scenario title uses that phase id in the `A…` prefix).
- Integer-only folders remain valid.

### `RoleMapEntry`

**Lands in:** `skills/spec/SKILL.md` › Spec docs role map; `templates/spec-docs-readme.md`; `spec_docs/README.md`

| Role | Emitted filename | Notes |
| ---- | ---------------- | ----- |
| Technical (unified) | `<slug>.tech.md` | New primary tech sibling |
| UI (optional) | `<slug>.ui.md` | Unchanged emit bar |
| Business rules (historical) | `<slug>.logic.md` | Dual-read only; no new seed |
| Types / API / storage (historical) | `<slug>.contracts.md` | Dual-read only; no new seed |
| Legacy data | `<slug>.data.md` | Unchanged dual-read exception |

Bare basename `tech.md` MUST join the create-spec and validate bare-basename stop lists alongside today’s banned bare seeds.

### `FoldedTechnicalNotes`

**Lands in:** `skills/spec/templates/spec.md` › Technical notes (folded)

| Subsection | Maps from |
| ---------- | --------- |
| Technical | Standalone slice or flat tech layout (replaces separate Rules + Contracts) |
| UI | Unchanged UI fold home |

## Commands

| Name | Lands in | Validates | Mutates |
| ---- | -------- | --------- | ------- |
| Promote to tech specs | `stages/tech-specs.md` | R1 (tech emit bar) through R8 (scoped rule ids); R12 (no tech chrome) through R15 (id rename on restructure) | gate Present? / Flow / progress; optional `.tech.md` |
| Promote to implementation plan | `stages/plan.md` | R9 (phases from slices) through R11 (crosscut to gates) | `.plan.md`; gate Phases + `phase_status` |
| Validate scoped ids | `scripts/validate` | R8 (scoped rule ids) | none (report only) |
| Audit bad slices | `analysis-checklist.md` | R5 (slice antipatterns); R6 (bad slice smells); R7 (additive rules only); R11 (crosscut to gates) | none (report only) |

### Promote to tech specs

Propose Present? for `tech` + `ui`, wait for settle, emit from `templates/tech.md` when `tech` is `yes`, run cohesion + Bad slice smells, refresh gate to `progress: tech`.

**Payload** (binding session facts):

| Field | Type | Required | Validation | Source |
| ---- | ---- | -------- | ---------- | ------ |
| folder | path | yes | `…/spec_docs/<slug>/` | author |
| present_tech | Present? token | yes | allowed tokens | author settle |
| present_ui | Present? token | yes | allowed tokens | author settle |

**Side effects:**

- Writes or skips `<slug>.tech.md` per `present_tech`.
- Updates gate Present? Reason cells from the settled proposal.
- MUST NOT invent Phases or `phase_status`.

### Validate scoped ids

Extend ID extraction beyond flat `[GRDQS][0-9]+` so compound forms participate in bare-citation and reuse checks.

**Side effects:**

- None on disk. Exit non-zero when bare compound citations or conflicting compound short names appear.

## External contracts

### Fixture pack for vertical tech

- **Kind:** storage (test fixtures) · **Lands in:** `skills/spec/scripts/fixtures/`
- **Request:** Add at least one pass fixture folder with `<slug>.tech.md` using compound slice and shared rule citations, keep or extend a historical `.logic.md` / `.contracts.md` fixture path, and add at least one expected-fail fixture that proves bare compound citations and conflicting short names are flagged.
- **Response:** `scripts/validate` green on pass fixtures; non-zero with the expected finding lines on fail fixtures.
- **Boundary validation:** fixture gates use the Present? Doc columns matching their era (new: `tech`/`ui`; historical: `logic`/`contracts`/`ui`). Fail fixtures SHOULD include a line that mixes a bare token with an unrelated full-form token so same-line leniency is tested per identity key.
- **Errors:** validate emits path-prefixed bare-citation or reused-id lines; pass-only coverage is not enough for the first cut.

### Docs role tables

- **Kind:** docs · **Lands in:** `skills/spec/templates/spec-docs-readme.md`, `spec_docs/README.md`, root `README.md`
- **Request:** Role / sibling wording names `<slug>.tech.md` and historical dual-read; Present? examples use `tech` + `ui`; ID examples include scoped forms written with metavariables.
- **Response:** Reader docs match the SKILL.md Spec docs role map after the change.
- **Boundary validation:** no Depth enum as sibling contract; quiet Design rules unchanged.
- **Errors:** stale logic/contracts-only wording is a docs defect for this feature’s Done when.

## State ownership and lifecycle

| State | Owner | Load | Refresh | Invalidate | Persisted? |
| ----- | ----- | ---- | ------- | ---------- | ---------- |
| Present? rows | `<slug>.gate.md` | create / promote / lean packet | promote settle; plan may refresh Flow | never auto-wipe historical Doc labels | yes (markdown) |
| Tech sibling body | `<slug>.tech.md` | promote when `yes` | mid-flight slice edits | fold back only on author ask | yes |
| Historical logic/contracts | existing folders | dual-read | convert only on consent | no auto-delete | yes |
| Template seeds on disk | `skills/spec/templates/` | skill load | this feature’s implement phases | remove retired seeds after `tech.md` ships | yes |

## Persistence changes

### Template and seed files

**Lands in:** `skills/spec/templates/`

| Path | Action | Purpose |
| ---- | ------ | ------- |
| `tech.md` | add | Unified vertical seed |
| `business-logic.md` | remove | Retired horizontal seed |
| `contracts.md` | remove | Retired horizontal seed |
| `gate.md` | extend Present? seed rows | `tech` + `ui` |
| `spec.md` | align folded notes | Technical + UI |
| `implementation-plan.md` | align Read first / comments | Contiguous slices; Cross-cutting → Pre-flight |

### Access control

- No secret values in tech shapes, sketches, footers, or error tables — secret **names** only (Design Constraints).

### Migration

1. Land `templates/tech.md` and update stages / SKILL / writing-style / design-quality / analysis-checklist that cite seeds or emit bars.
2. Point validate + fixtures at compound IDs, dotted sub-phases, bare `tech.md`, and expected-fail cases.
3. Remove `business-logic.md` and `contracts.md` seeds once no stage path references them.
4. Sync README role tables. Do not rewrite archived or untouched historical spec folders. Convert a live folder only with explicit author consent (see D8 (convert on consent)).

## Rollout and compatibility

- New folders after this ships: Present? `tech` + `ui`; emit `<slug>.tech.md` when settled `yes`.
- In-flight folders already at logic/contracts Present?: leave horizontal until the author explicitly consents to convert; dual-read continues. Convert replaces historical siblings in one session and does not mix file roles (see D8 (convert on consent)).
- Plugin consumers update via `./scripts/update-user-spec-skill.sh` (Project conventions › Other commands) after merge — out of band for validate.
- UI template overhaul remains a later spec (D6 (defer ui template)); keep UI-specific Created because / TL;DR wording scoped so it does not fight R12 (no tech chrome).
