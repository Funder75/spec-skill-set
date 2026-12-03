---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: plan
phase_status:
  "1": Not started
  "2": Not started
  "3": Not started
---

# Vertical technical spec — gate

## Source

> Chat design analysis on 2026-12-03 comparing horizontal two-file logic/contracts cleanup against real feature specs in `/Users/dan/Documents/smart-home` (`tv-tizen-shell`, `tv-glance-home`, `tv-return-home`, `tv-ev-glance`, `tv-home-structure`). Supersedes and removes the unpromoted `spec_docs/logic-contracts-overhaul/` draft (D7 (supersede logic overhaul)). Design-only packet approved in chat on 2026-12-03.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| `skills/spec/templates/tech.md` | templates | Missing | Add Shared / Slices / Cross-cutting seed |
| `skills/spec/templates/business-logic.md` | templates | Horizontal logic seed | Remove; keep historical dual-read |
| `skills/spec/templates/contracts.md` | templates | Horizontal contracts seed | Remove; keep historical dual-read |
| `skills/spec/templates/gate.md` | templates | Present? `logic`/`contracts`/`ui` | Seed `tech`/`ui`; keep historical rows |
| `skills/spec/templates/spec.md` | templates | Folded Rules / Contracts / UI | Fold to Technical + UI |
| `skills/spec/templates/implementation-plan.md` | templates | Horizontal Read first examples | Slice Read first; Cross-cutting → Pre-flight |
| `skills/spec/SKILL.md` | skill | Logic + contracts roles | Role map `.tech.md`; scoped IDs; Present? |
| `skills/spec/stages/create-spec.md` | stages | Lean Present? logic/contracts/UI | Lean `tech`/`ui`; ban bare `tech.md` |
| `skills/spec/stages/tech-specs.md` | stages | Split emit bars + chrome | Unified emit; slicing; drop tech chrome |
| `skills/spec/stages/plan.md` | stages | Design-only phase invent | Slice inputs; sub-phases; historical fallback |
| `skills/spec/stages/implement.md` | stages | Scattered line-range cites | Contiguous slice ranges; scoped JIT IDs |
| `skills/spec/stages/audit.md` | stages | Sibling read list omits `.tech.md` | Read `.tech.md`; Present?/gate Progress |
| `skills/spec/stages/fill-conventions.md` | stages | Stack notes name `.contracts.md` | Name `.tech.md` (+ historical contracts) |
| `skills/spec/design-quality.md` | quality | Horizontal readiness | Slice coverage; Shared; Cross-cutting gates |
| `skills/spec/writing-style.md` | style | Flat ID cite forms | Scoped IDs; anti-mirror; vertical skim |
| `skills/spec/analysis-checklist.md` | audit | Logic/contracts + stale Depth | Bad smells; slice coverage; gate Present? |
| `skills/spec/scripts/validate` | scripts | Flat `[GRDQS]` only | Compound IDs; dotted phases; bare `tech.md` |
| `skills/spec/scripts/fixtures/` | tests | Pass-only `*-ok` folders | Pass + fail fixtures for compound IDs |
| `skills/spec/templates/spec-docs-readme.md` | docs | Logic/contracts role table | `.tech.md` + historical roles; scoped IDs |
| `spec_docs/README.md` | docs | Mirrors role table | Sync with template README |
| `README.md` | docs | Mentions split tech siblings | Name unified `<slug>.tech.md` |

## Flow

Stakeholder glance of folder progress. Checkboxes mirror Progress; Progress stays canonical. See this tree’s `README.md` for the lifecycle sequence diagram.

- [x] **Design** — Scope accepted; Design stays the human baseline.
⬇︎ _human gate_
- [x] **Tech docs** — Technical docs and Present? settled.
⬇︎ _human gate_
- [ ] **Plan** — Implementation plan written _(current)_.
⬇︎ _ai or human gate_
- [ ] **Implementing** — Phases in progress.
⬇︎ _human gate_
- [ ] **Archive** — Folder moved when work is finished.

## Present?

| Doc | Present? | Reason |
| --- | -------- | ------ |
| logic | yes | emit bar: multi-step promote/plan/implement workflows + slicing / additive-rule / scoped-ID invariants |
| contracts | yes | emit bar: template zones, Present? schema, compound ID grammar, role-map filenames beyond Design |
| ui | not needed | emit bar not met; no product UI; D6 (defer ui template) |

## Phases

| Phase | Name | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ---- | ----- | ---------- | --------------- | ------------- |
| **1** | Unified tech emit | High | automated | — | — | n/a |
| **2** | Plan and implement slices | Medium | automated | 1 | — | n/a |
| **3** | Validate scoped ids | High | automated | 2 | — | n/a |
