# Drop v1 wording — implementation plan

Phases for [drop-v1-wording.spec.md](./drop-v1-wording.spec.md).

Per-phase Status lives on [drop-v1-wording.gate.md](./drop-v1-wording.gate.md) (`phase_status`). Values: `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

| Phase | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ---- | ----- | ---------- | --------------- |
| **1** | Rephrase v1 copy | Low | automated | — | — |

## Phase 1 — Rephrase v1 copy

**Tracker phase:** n/a

**Goal:** Live skill templates, stages, helpers, README, and matching fixtures no longer use “v1” as a version or scope shorthand; epic seeds say Includes / Excludes.

**Covers:** G1 (author labels), G2 (skill hedges), D1 (includes excludes), D2 (plain bounds), D3 (no archive rewrite)

**Read first:**

- [drop-v1-wording.spec.md › Goals and acceptance criteria](./drop-v1-wording.spec.md#goals-and-acceptance-criteria)
- [drop-v1-wording.spec.md › Decisions](./drop-v1-wording.spec.md#decisions)

**Tier:** Low — mechanical wording pass with decided replacements

**Close:** automated

**Not in this phase:** Archive corpus under `spec_docs/archive/`; Gated rebrand; product-version fields

**Deliverables:**

- `skills/spec/templates/epic.md` — extend: TL;DR and suggested-spec bullets `Includes` / `Excludes`
- `skills/spec/stages/create-spec.md` — extend: seed mapping, clarify asks, and ban text drop “v1”
- `skills/spec/SKILL.md` — extend: same-tree and related hedges without “v1”
- `skills/spec/stages/tech-specs.md` — extend: portfolio-fates heading and body without “v1”
- `skills/spec/design-quality.md` — extend: examples and hedges without “v1”
- `skills/spec/analysis-checklist.md` — extend: sibling-spec row without “v1”
- `skills/spec/stages/linear-sync/link-document.md` — extend: Choices / tripwire hedges without “v1”
- `skills/spec/scripts/fixtures/` — extend: fixture labels match live templates
- `README.md` — extend: suggested-spec seed copy matches Includes / Excludes
- `spec_docs/todos.md` — extend: remove the promoted “V1 is often used…” line (if still present)

**Approach** (advisory):

1. **`skills/spec/templates/epic.md`** — Replace `v1 includes` / `v1 excludes` with `Includes` / `Excludes` in TL;DR and suggested-spec seed comments. Reminder: D1 (includes excludes).
2. **`skills/spec/stages/create-spec.md`** — Update seed mapping, “do not ask v1 scope” wording, clarify must-asks, suggested-spec four-bullet description, and the `Capabilities (v1)` ban so they match Includes / Excludes and plain “scope”. Reminder: G1 (author labels).
3. **`skills/spec/SKILL.md`**, **`stages/tech-specs.md`**, **`design-quality.md`**, **`analysis-checklist.md`**, **`stages/linear-sync/link-document.md`** — Grep for `\bv1\b` / `V1` and rephrase each hit as a plain bound; do not invent a version field. Reminder: D2 (plain bounds), G2 (skill hedges).
4. **`skills/spec/scripts/fixtures/`** — Align any fixture epic/spec bullets that still say `v1 includes` / `v1 excludes`. Reminder: G2 (skill hedges).
5. **`README.md`** — Match suggested-spec seed wording to Includes / Excludes. Reminder: G1 (author labels).
6. **`spec_docs/todos.md`** — Delete the promoted line if it remains. Reminder: D3 (no archive rewrite) — do not touch `archive/`.
7. Run Low verify on this folder. Reminder: G2 (skill hedges).

### Acceptance scenarios

- [x] **A1.1 — Epic seed labels**
  - Journey: —
  - Check: automated
  - Given the epic template and create-spec seed mapping
  - When an author writes a new suggested-spec section
  - Then the bullets are `Includes` / `Excludes` and create maps them per G1 (author labels)

- [x] **A1.2 — Skill hedges**
  - Journey: —
  - Check: automated
  - Given a grep of live `skills/spec/` (excluding unrelated third-party text if any)
  - When the phase is complete
  - Then no author-facing or stage hedge still uses “v1” as a version or scope shorthand per G2 (skill hedges)

- [x] **A1.3 — Archive untouched**
  - Journey: —
  - Check: agent
  - Given D3 (no archive rewrite)
  - When the phase lands
  - Then `spec_docs/archive/` was not edited for this wording pass

### Done when

- [x] Tier verify passes (Project conventions in `spec_docs/README.md`)
- [x] Grep of live skill paths shows no remaining `v1 includes` / `v1 excludes` / “in v1” scope hedges covered by G1 (author labels) and G2 (skill hedges)
- [x] `spec_docs/archive/` unchanged for this work

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low verify (`validate` this folder) | automated | Close-out command result |
| A1.1–A1.2 | automated | Close-out grep / file cites |
| A1.3 | agent | Close-out note that archive was not touched |

**Ask-before:** —

### Close-out

- Verified: Low verify pass — `/bin/sh skills/spec/scripts/validate spec_docs/drop-v1-wording/` (exit 0). A1.1 — `skills/spec/templates/epic.md` and `stages/create-spec.md` seed map use `Includes` / `Excludes`; `scripts/validate` matches those labels. A1.2 — `rg '\bv1\b|\bV1\b' skills/spec README.md` empty. A1.3 — `git status` / `git diff` on `spec_docs/archive/` empty for this work.
- Deviations: Also updated `skills/spec/scripts/validate` (not listed in Deliverables) so epic suggested-spec checks accept `Includes` / `Excludes`. `spec_docs/todos.md` already lacked the promoted V1 line — no edit.
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —
