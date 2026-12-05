---
kind: feature
epic: implementation-rigor-epic
depends_on: phase-execution-blueprint
work_item: n/a
tracker_spec_url: n/a
progress: archived
tech: emitted
schema_version: 1
---

# Verification review hardening

- **Design:** [verification-review-hardening.design.md](./verification-review-hardening.design.md)
- **Tech:** [verification-review-hardening.tech.md](./verification-review-hardening.tech.md)

## Source

> Created from `spec_docs/implementation-rigor-epic/implementation-rigor-epic.epic.md` › S4 (verification hardening) on 2026-12-05. Chat approved design shape A (hard-stop pre-code drift) and D1 (hard stop drift) on 2026-12-05.

## Stages

| Stage | State |
| ----- | ----- |
| Design | Done |
| Tech | Done |
| Implementation plan | Done |
| Implementation | Done |

---

# Implementation plan

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Agent check ownership | Done | Medium | automated | — | — | n/a |
| 2 | Pre-code drift and review rubric | Done | Medium | automated | 1 | — | n/a |

## Phase 1 — Agent check ownership

**Goal:** Plan, design-quality, and implement's Verify tiers `none` path constrain when scenario Check / Gates owner may be `agent`, and Ready / Phase close reject agent ownership for executable behaviour under a Lands in line.

**Covers:**

- G1 (automated check bar)
- SL1 (check ownership)
- SL1/R1 (agent check bar)
- SL1/R2 (agent evidence)

**Read first:**

- [verification-review-hardening.tech.md › SL1 (check ownership)](./verification-review-hardening.tech.md#sl1-check-ownership)

**Tier reason:** Medium — compose agent-owner policy across plan Gates and design-quality Ready / Phase close while preserving visual-prefer-agent and Close values

**Not in this phase:** Medium/High pre-code Lands in hard stop (SL2 (pre-code drift)). Five-point Review gate and assertion-quality checklist rows (SL3 (review rubric)).

### Acceptance scenarios

- [x] **A1.1 — Executable behaviour cannot use owner agent**
  - Journey: —
  - Check: agent
  - Given plan Gates guidance and design-quality Phase close / Ready rows
  - When a scenario or Gates row checks executable behaviour under a Lands in line
  - Then the owner MUST be `automated`, the Test plan MUST name committed tests, and owner `agent` MUST NOT satisfy that gate

- [x] **A1.2 — Agent stays for prose and observable artifacts**
  - Journey: —
  - Check: agent
  - Given the allowed-owner table for prose, layout, copy, and host-only checks
  - When an author sets Check / Gates owner
  - Then prose and observable layout or copy may use `agent` with Close-out evidence; auth, secrets, stored-data, and migrations stay `human`

- [x] **A1.3 — Throwaway runs and none do not authorize agent for executable logic**
  - Journey: —
  - Check: agent
  - Given a Verify tiers `none` row (plan, design-quality, or implement verify bullet) or an ad-hoc REPL / uncommitted scratch run
  - When closing an executable-logic gate under a Lands in line
  - Then throwaway manual runs and Verify tiers `none` MUST NOT authorize owner `agent` for that executable behaviour; non-executable review-observable evidence may still use `agent` with Close-out evidence

- [x] **A1.4 — Agent rows need an evidence ref**
  - Journey: —
  - Check: agent
  - Given a Gates row with owner `agent`
  - When review scores Close-out
  - Then a missing path, screenshot, or artifact ref fails that row

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/verification-review-hardening/` exits 0
- [x] Project docs / other markdown updated per Documenting changes when they describe agent Check ownership

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1–A1.4 | agent | Close-out quotes plan Gates, design-quality Ready / Phase close, and implement Verify tiers `none` lines |
| Tier verify | automated | This folder's validate exits 0 |
| Documenting changes | agent | Close-out names the README paths touched or why unchanged |

**Ask-before:** —

### Close-out

- Verified:
  - A1.1 — `skills/spec/stages/plan.md` Gates owner: "owner MUST be `automated` and the phase **Test plan** MUST name the committed tests; owner `agent` MUST NOT satisfy that gate". `skills/spec/design-quality.md` Ready row **Executable owner**; Phase close How to apply: "**Check** / Gates owner MUST be `automated` … Owner `agent` MUST NOT satisfy that gate". Bad vs good: "Executable behaviour under Lands in with Check `agent`" → automated with named tests.
  - A1.2 — plan Gates + Phase close keep prefer-`agent` for visual/copy with Close-out evidence; auth/secrets/stored-data/migration stay `human`; Close remains only `automated` or `human`.
  - A1.3 — plan Gates: throwaway REPL/scratch MUST NOT count as automated; Verify tiers `none` "MUST NOT authorize owner `agent` for executable behaviour". implement Session checklist: "`none` does not open owner `agent`" for executable Lands in; non-executable may still use `agent` with Close-out evidence. design-quality Phase close: "`none` MUST NOT authorize owner `agent` for that executable behaviour".
  - A1.4 — plan Gates evidence clause + Phase close agent bullet: Close-out MUST name check and evidence ref; missing ref fails. Bad vs good: Owner `agent` "looks fine" with no path → fail.
  - Tier verify — `/bin/sh skills/spec/scripts/validate spec_docs/verification-review-hardening/` exits 0.
  - Documenting changes — updated Binding / agent-owner wording in `README.md`, `spec_docs/README.md`, and `skills/spec/templates/spec-docs-readme.md` (Binding lines + Verify tiers `none` comment).
- Deviations: —
- Follow-ups: Template `skills/spec/templates/spec-docs-readme.md` Binding / Verify-tiers comment is a contract-path touch; PR should either hop `SCHEMA_VERSION` or check No schema bump.
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Pre-code drift and review rubric

**Goal:** Medium and High implement sessions hard-stop on stale Lands in paths or symbols before code, and every Reviewing unit scores the five-point rubric including empty or tautological assertion fails.

**Covers:**

- G2 (pre-code drift)
- G3 (review rubric)
- SL2 (pre-code drift)
- SL2/R1 (lands in hard stop)
- SL3 (review rubric)
- SL3/R1 (five-point rubric)
- SL3/R2 (assertion quality)

**Read first:**

- [verification-review-hardening.tech.md › SL2 (pre-code drift)](./verification-review-hardening.tech.md#sl2-pre-code-drift)
- [verification-review-hardening.tech.md › SL3 (review rubric)](./verification-review-hardening.tech.md#sl3-review-rubric)

**Tier reason:** Medium — extend implement pre-code and Review gate with Blocked Close-out and analysis-checklist assertion flags without adding a second reviewer

**Not in this phase:** Agent Check / Gates ownership policy on plan and design-quality (SL1 (check ownership)).

### Acceptance scenarios

- [x] **A2.1 — Medium and High stop on stale Lands in**
  - Journey: —
  - Check: agent
  - Given a Medium or High phase whose Read first Lands in line is not marked `new`
  - When the path is missing or the named symbol no longer resolves
  - Then implement stops before code, sets Status `Blocked`, and fills Close-out **Blocked** with reason, date, and check id

- [x] **A2.2 — New Lands in and Low skip the hard stop**
  - Journey: —
  - Check: agent
  - Given a Lands in line marked `new`, or a Low-tier phase
  - When pre-code runs
  - Then path existence and symbol resolve are skipped for `new`, and Low keeps today's lighter pre-code bar

- [x] **A2.3 — Soft warn-and-continue is forbidden**
  - Journey: —
  - Check: agent
  - Given a non-`new` Lands in miss with no recorded departure
  - When the implementer wants to continue coding
  - Then soft warn-and-continue without a packet fix or explicit Close-out departure MUST NOT be used

- [x] **A2.4 — Review scores five fixed points**
  - Journey: —
  - Check: agent
  - Given a unit marked `Reviewing`
  - When the single review subagent runs
  - Then it scores Diff vs Lands in, Rule-by-rule, Out of scope, Test assertion quality, and Close-out integrity before pass or fail

- [x] **A2.5 — Empty or tautological tests fail the rubric**
  - Journey: —
  - Check: agent
  - Given required automated tests that assert only `true`, have empty bodies, or cannot fail for the behaviour under test
  - When review or audit runs the assertion-quality check
  - Then those tests MUST NOT satisfy the test assertion quality point, and analysis-checklist Missing — implementation flags them

- [x] **A2.6 — Dual reviewers stay forbidden**
  - Journey: —
  - Check: agent
  - Given the updated Review gate
  - When a unit is reviewed
  - Then exactly one review subagent runs, with one autofix then re-check of findings only

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/verification-review-hardening/` exits 0
- [x] Project docs / other markdown updated per Documenting changes when they describe implement pre-code or Review gate behaviour

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A2.1–A2.6 | agent | Close-out quotes implement Match-the-tier, Review gate, and analysis-checklist rows |
| Tier verify | automated | This folder's validate exits 0 |
| Documenting changes | agent | Close-out names the README paths touched or why unchanged |

**Ask-before:** —

### Close-out

- Verified:
  - A2.1 — `skills/spec/stages/implement.md` › Match the session to the tier Medium: "On a miss with no intentional departure: stop; do not edit code; set Status `Blocked`; fill Close-out **Blocked** with reason, date, and check id; command line `n/a — pre-code Lands in`". High: "Same pre-code Lands in hard stop as Medium". Phase status **Blocked**: "pre-code Lands in miss" and "`n/a — pre-code Lands in` plus check id".
  - A2.2 — Medium: "Skip path existence and symbol resolve when the Lands in symbol or mode is `new`". Low: "Keep today's lighter pre-code bar (no Lands in hard stop)".
  - A2.3 — Medium: "Soft warn-and-continue without a recorded Close-out departure MUST NOT be used".
  - A2.4 — Review gate: "MUST score the unit against all five points below" — Diff vs Lands in, Rule-by-rule, Out of scope, Test assertion quality, Close-out integrity. "Do not add a second scored table or new Review packet columns".
  - A2.5 — Review gate Test assertion quality: "assert only `true`, have empty bodies, or cannot fail … MUST NOT satisfy this point". `skills/spec/analysis-checklist.md` › Missing — implementation **Assertion quality** row flags the same cases.
  - A2.6 — Review gate In short / body: "exactly one review subagent"; "one autofix, then the same reviewer re-checks only its findings"; "A dual-reviewer loop (two review agents) MUST NOT be required".
  - Tier verify — `/bin/sh skills/spec/scripts/validate spec_docs/verification-review-hardening/` exits 0.
  - Documenting changes — updated Binding / pre-code + Review rubric wording in `README.md`, `spec_docs/README.md`, and `skills/spec/templates/spec-docs-readme.md`.
- Deviations: —
- Follow-ups: Template `skills/spec/templates/spec-docs-readme.md` Binding touch is a contract-path change; PR should either hop `SCHEMA_VERSION` or check No schema bump.
- Blocked: —
- Ran while awaiting: —
