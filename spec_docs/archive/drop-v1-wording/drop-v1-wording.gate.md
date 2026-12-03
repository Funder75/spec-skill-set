---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: archived
phase_status:
  "1": Done
---

# Drop v1 wording — gate

## Source

> `spec_docs/todos.md` line: “V1 is often used all over the place - but I'm not sure it makes sense, as a spec only defines one version. Review and see if we should rephrase it.” Lean packet approved in chat on 2026-12-03 (approach B: full de-v1 in the live skill tree; no archive rewrite).

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| `skills/spec/templates/epic.md` | templates | `v1 includes` / `v1 excludes` seed bullets | `Includes` / `Excludes` |
| `skills/spec/stages/create-spec.md` | stages | v1 seed mapping, clarify asks, Capabilities (v1) ban | Plain scope labels and bans |
| `skills/spec/SKILL.md` | skill | “in v1” same-tree and related hedges | Plain bounds |
| `skills/spec/stages/tech-specs.md` | stages | Portfolio fates (v1) | Plain portfolio bounds |
| `skills/spec/design-quality.md` | helpers | “Not in v1” examples; v1 surface hedges | Plain Out of scope examples |
| `skills/spec/analysis-checklist.md` | audit | “same v1 surface” sibling row | Plain scope wording |
| `skills/spec/stages/linear-sync/link-document.md` | linear | Choices (v1); tripwire “in v1” | Plain choices / deferrals |
| `skills/spec/scripts/fixtures/` | fixtures | Labels mirror old v1 bullets | Match live templates |
| `README.md` | docs | Suggested-spec seed mentions v1 scope | Includes / Excludes |
| `spec_docs/todos.md` | ideas | Loose v1 wording todo | Remove when folder exists |

## Flow

Stakeholder glance of folder progress. Checkboxes mirror Progress; Progress stays canonical. See this tree’s `README.md` for the lifecycle sequence diagram.

- [x] **Design** — Scope accepted; Design stays the human baseline.
⬇︎ _human gate_
- **n/a** **Tech docs** — No separate Tech promote (Present? folded / not needed).
⬇︎ _human gate_
- [x] **Plan** — Implementation plan written.
⬇︎ _ai or human gate_
- [x] **Implementing** — Phases finished.
⬇︎ _human gate_
- [x] **Archive** — Folder moved when work is finished.

## Present?

| Doc | Present? | Reason |
| --- | -------- | ------ |
| logic | not needed | Wording pass only; no business rules sibling |
| contracts | not needed | No types, API, or persistence |
| ui | not needed | No product UI |
| plan | yes | Thin lean plan written with Design |

## Phases

| Phase | Name | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ---- | ----- | ---------- | --------------- | ------------- |
| **1** | Rephrase v1 copy | Low | automated | — | — | n/a |
