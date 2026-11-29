# Code-close implementation plan — implementation plan

Phases for [code-close-implementation-plan.spec.md](./code-close-implementation-plan.spec.md).

**Status values:** `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

| Phase | Status | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- |
| **1** | Done | Plan closeness guidance | Low | automated | — | — |

## Phase 1 — Plan closeness guidance

**Tracker phase:** n/a

**Goal:** New plans require Approach with land-in paths and ordered steps; short sketches stay under the Superpowers ceiling; agents are the primary plan readers; no new default person stops.

**Covers:** G1 (required land-in), G2 (sketch bounds), G3 (human stops), R1 (approach required), R2 (sketch short), R3 (superpowers ceiling), R4 (guidance only), R5 (human stops), R6 (agent reader), D1 (guidance only), D2 (approach always)

**Read first:**

- [code-close-implementation-plan.spec.md › Technical notes › Rules](./code-close-implementation-plan.spec.md#rules)
- [code-close-implementation-plan.spec.md › D1 (guidance only)](./code-close-implementation-plan.spec.md#d1-guidance-only--reject-large-plan-blocks-via-guidance-not-validate)
- [code-close-implementation-plan.spec.md › D2 (approach always)](./code-close-implementation-plan.spec.md#d2-approach-always--approach-is-required-on-every-phase)

**Tier:** Low — settled MUST / MUST NOT prose in known guidance files; D1 (guidance only) and D2 (approach always) already chose the shape

**Close:** automated

**Not in this phase:** Lean phase-handoff (S9 (lean handoff)); a validate fence-size check; Superpowers-level plans or a second peer planning skill; rewriting historical plans in other repos; changing Close / Gates / Pre-flight semantics beyond G3 (human stops); Present? / Progress / Flow contracts (S4 (promotion contract), S5 (tech flow))

**Deliverables:**

- `skills/spec/templates/implementation-plan.md` — extend: Approach required each phase (not “include when”); author comments require ordered steps with real land-in paths; short sketches only when shape is ambiguous; forbid large / pasteable blocks; name the Superpowers ceiling
- `skills/spec/stages/plan.md` — extend: Approach MUST appear each phase with land-in paths and ordered steps; guiding code stays short; MUST NOT ship pasteable full modules; agents are primary plan readers; humans skim order and landing points; MUST NOT add default person stops beyond Pre-flight, Ask-before, and Close `human`
- `skills/spec/writing-style.md` — extend: plan primary reader = agent; humans secondary for order and landing points (split from Tech’s developer-primary line)
- `skills/spec/design-quality.md` — extend: name the Superpowers ceiling next to the existing 5–15 line sketch / pasteable ban so G2 (sketch bounds) and R3 (superpowers ceiling) share one phrase
- `README.md` — extend: align the plan one-liner with required Approach, land-in paths, and the pasteable-module ban (Documenting changes)

**Approach** (advisory):

1. In `skills/spec/templates/implementation-plan.md`, change the Approach HTML comment from “include when” to required. Require ordered steps with real source paths. Allow short sketches only when shape is ambiguous. Forbid large / pasteable modules and name the Superpowers ceiling (R1 (approach required), R2 (sketch short), R3 (superpowers ceiling)).
2. In `skills/spec/stages/plan.md`, tighten the Approach contract and What-to-write Approach row: Approach MUST appear each phase; land-in paths and ordered steps are required; Deliverables alone MUST NOT replace Approach. Keep guiding code short. MUST NOT ship pasteable full modules. State agent-first readers and that humans skim order and landing points (R6 (agent reader)). State MUST NOT add default person stops beyond Pre-flight, Ask-before, and Close `human` (R5 (human stops)). Do not add a validate fence-size rule (R4 (guidance only), D1 (guidance only)).
3. In `skills/spec/writing-style.md`, split the Reader section so the plan’s primary reader is an agent; keep Tech (and audit) as developer-primary unless already split. Humans skim plan order and landing points only.
4. In `skills/spec/design-quality.md`, add one named Superpowers-ceiling line beside the Approach bad/good sketch bounds (about 5–15 lines; no pasteable modules).
5. In repo `README.md`, update the plan sentence so it matches required Approach with land-in paths and the pasteable ban.

**Do:**

```text
template Approach → required; ordered land-in steps; short sketch OK
plan.md → MUST Approach each phase; agent-first; no new person stops
writing-style → plan reader = agent
design-quality → name Superpowers ceiling next to 5–15 line bound
```

**Do not:** Add a validate fence-size heuristic; paste full modules into the plan seed; add new default person stops; rewrite historical plans in other repos; touch S9 (lean handoff).

### Acceptance scenarios

- [x] **A1.1 — Approach required with land-in paths**
  - Journey: —
  - Check: agent
  - Given `skills/spec/templates/implementation-plan.md` and `skills/spec/stages/plan.md` after this phase
  - When an author writes a new implementation plan phase
  - Then Approach is required with ordered steps and real land-in paths, and Deliverables alone MUST NOT replace it (G1 (required land-in), R1 (approach required), D2 (approach always))

- [x] **A1.2 — Sketch bounds under Superpowers ceiling**
  - Journey: —
  - Check: agent
  - Given the plan template, plan stage, and design-quality after this phase
  - When guiding code appears in Approach
  - Then short sketches (about 5–15 lines) are allowed when shape is ambiguous, pasteable full modules are forbidden, and the Superpowers ceiling is named — by guidance only, not validate (G2 (sketch bounds), R2 (sketch short), R3 (superpowers ceiling), R4 (guidance only), D1 (guidance only))

- [x] **A1.3 — No new default person stops**
  - Journey: —
  - Check: agent
  - Given `skills/spec/stages/plan.md` after this phase
  - When plan guidance lists person stops
  - Then it MUST NOT add default stops beyond Pre-flight, Ask-before, and Close `human` (G3 (human stops), R5 (human stops))

- [x] **A1.4 — Agents are primary plan readers**
  - Journey: —
  - Check: agent
  - Given `skills/spec/writing-style.md` and `skills/spec/stages/plan.md` after this phase
  - When a reader looks up who the plan is for
  - Then agents are the primary plan readers and humans skim execution order and landing points (G3 (human stops), R6 (agent reader))

### Done when

- [x] Tier verify passes (Project conventions in `spec_docs/README.md`)
- [x] Project docs updated per Documenting changes (`README.md` plan one-liner)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low verify (`validate` on this folder) | automated | Close-out command result |
| A1.1–A1.4 | agent | Close-out note + template / stage / style paths |
| Documenting changes (`README.md`) | agent | Close-out note + README path |

**Ask-before:** —

### Close-out

- Verified:
  - Low verify: pass — `/bin/sh skills/spec/scripts/validate spec_docs/code-close-implementation-plan/` (exit 0)
  - A1.1: Approach required with land-in paths — `skills/spec/templates/implementation-plan.md` (Approach comment: required each phase; land-in paths); `skills/spec/stages/plan.md` › Approach contract MUST include Approach every phase; Deliverables MUST NOT replace
  - A1.2: Sketch bounds / Superpowers ceiling — template forbids pasteable modules and names Superpowers ceiling; `plan.md` MUST NOT ship pasteable modules; `design-quality.md` › Approach names Superpowers ceiling beside 5–15 line bound; no validate fence-size rule added
  - A1.3: No new default person stops — `plan.md` › Approach contract MUST NOT add default stops beyond Pre-flight, Ask-before, and Close `human`
  - A1.4: Agent-primary plan readers — `writing-style.md` › Reader (Plan primary = agent); `plan.md` › Approach contract states agents primary, humans skim order and landing points
  - Documenting changes: `README.md` plan one-liner now requires Approach with land-in paths and bans pasteable modules
- Deviations: —
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —
