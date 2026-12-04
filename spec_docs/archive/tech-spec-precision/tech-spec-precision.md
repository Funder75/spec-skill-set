---
kind: feature
epic: implementation-rigor-epic
depends_on: —
work_item: n/a
tracker_spec_url: n/a
progress: archived
tech: emitted
schema_version: 1
---

# Tech spec precision

- **Design:** [tech-spec-precision.design.md](./tech-spec-precision.design.md)
- **Tech:** [tech-spec-precision.tech.md](./tech-spec-precision.tech.md)

## Source

> Created from `spec_docs/implementation-rigor-epic/implementation-rigor-epic.epic.md` › S1 (tech precision) on 2026-12-04. Approach A: extend Interfaces and Rules (no new peer sections).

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
| 1 | Template and Writing pins | Done | Medium | automated | — | 2 | n/a |
| 2 | Quality flag rows | Done | Low | automated | — | 1 | n/a |

## Phase 1 — Template and Writing pins

**Goal:** The technical template and tech-specs Writing stage pin exact wire lines, omit-or-pin, branch evidence, and mirror/caller callouts, without a schema hop.

**Covers:**

- G1 (exact wire contracts)
- G2 (branching examples)
- G3 (pattern and callers)
- R1 (wire lines)
- R2 (omit or pin)
- R3 (branch evidence)
- R4 (mirror callers)
- R6 (no schema hop)

**Read first:**

- [tech-spec-precision.tech.md](./tech-spec-precision.tech.md)

**Tier reason:** Medium — composing new pin shapes across template comments and Writing refuse lines

**Not in this phase:** design-quality and analysis-checklist rows (R5 (quality flags)). Phase Approach and test-plan work for S2 (execution blueprint). Ambiguity gate and review-rubric work for S3 (ambiguity gate) and S4 (verification hardening).

**Approach** (advisory):

1. Pin Interfaces comments for exact wire lines, omit-or-pin, and no schema hop — R1 (wire lines), R2 (omit or pin), R6 (no schema hop).
2. Pin Rules comments for branch evidence and Mirror / Update callers callouts — R2 (omit or pin), R3 (branch evidence), R4 (mirror callers).
3. Add Writing refuse samples and the search-before-omit requirement — R2 (omit or pin), R3 (branch evidence), R4 (mirror callers).

### Acceptance scenarios

- [x] **A1.1 — Interfaces comments list exact wire fields**
  - Journey: Promote a technical spec with contracts, step 2
  - Check: agent
  - Given Shared and slice `### Interfaces` comments in the technical template
  - When an author promotes a design that has an external surface
  - Then every Interface entry field is named, and filled lines must be exact tokens or `n/a`

- [x] **A1.2 — Multi-condition rules need a table or examples**
  - Journey: Promote a technical spec with contracts, step 3
  - Check: agent
  - Given a rule with precedence, bootstrap, or two inputs
  - When Writing checks the draft technical spec
  - Then it requires a decision table or two input-to-output examples under that rule

- [x] **A1.3 — Mirror and Update callers callout shapes are specified**
  - Journey: Promote a technical spec with contracts, step 4
  - Check: agent
  - Given a slice (or flat body) with a nearby pattern or a caller that must change
  - When the template and Writing guidance are applied
  - Then Mirror and Update callers use the named shapes, and omit is refused until Lands in symbols and nearby tests are searched

- [x] **A1.4 — Empty pins are omitted**
  - Journey: Promote a technical spec with contracts, Goes wrong when (empty pins)
  - Check: agent
  - Given no external surface, a single-condition rule, or no callers
  - When the technical spec is emitted
  - Then Interfaces, branch tables, and caller callouts are omitted rather than left empty

- [x] **A1.5 — Schema integer stays 1**
  - Journey: —
  - Check: agent
  - Given this change is guidance in comments and Writing only
  - When the phase lands
  - Then `skills/spec/SCHEMA_VERSION` stays `1` and `UPDATE_CHANGES.md` gains no hop block

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/tech-spec-precision/` exits 0

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1–A1.5 | agent | Close-out quotes the edited template comment or Writing refuse line |
| Tier verify | automated | This folder's validate exits 0 |

**Ask-before:** —

### Close-out

- Verified: A1.1 Shared/slice Interfaces comments list Kind through Side effects and exact-token/`n/a` (templates/tech.md ~L67, ~L145). A1.2 Rules comments require table or two examples (templates/tech.md ~L41, ~L113); Writing refuse: "Refuse emit: multi-condition rules need a table or two input-to-output examples under the rule." (tech-specs.md ~L147). A1.3 Mirror/Update callers shapes before Rules; Pin refuse requires Lands in / nearby-tests search before omit (templates/tech.md ~L29–L37, ~L101–L109; tech-specs.md ~L142). A1.4 Writing refuse: "Refuse emit: omit empty Interfaces, branch tables, and caller callouts." (tech-specs.md ~L148). A1.5 SCHEMA_VERSION=1; UPDATE_CHANGES.md has no hop blocks. Tier verify: `/bin/sh skills/spec/scripts/validate spec_docs/tech-spec-precision/` exit 0 (re-run after Close-out cite fix).
- Deviations: Review fail 2026-12-04 — sibling Close-out used a colliding `R5 (path…)` cite form; this unit re-verified after that rewrite.
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Quality flag rows

**Goal:** Ready to implement and Missing — docs each carry the four pin-miss checks with matching names.

**Covers:**

- G1 (exact wire contracts)
- G2 (branching examples)
- G3 (pattern and callers)
- R5 (quality flags)

**Read first:**

- [tech-spec-precision.tech.md](./tech-spec-precision.tech.md)

**Tier reason:** Low — add specified table rows; Pass when and Flag when are already decided

**Not in this phase:** Template Interfaces or Rules comment edits, and Writing refuse samples (phase 1). Do not invent new top-level External contracts or Branching examples sections.

### Acceptance scenarios

- [x] **A2.1 — Ready to implement flags loose pins**
  - Journey: Promote a technical spec with contracts, step 5
  - Check: agent
  - Given `design-quality.md` › Ready to implement
  - When the four checks from R5 (quality flags) are added
  - Then each row uses the shared check name and the Pass when text from that rule

- [x] **A2.2 — Missing — docs flags the same misses**
  - Journey: —
  - Check: agent
  - Given `analysis-checklist.md` › Missing — docs
  - When the same four checks are added
  - Then each row uses the shared check name and the Flag when text from R5 (quality flags)

- [x] **A2.3 — Implementers still rely on pinned callouts**
  - Journey: Implement from a pinned technical spec, step 2
  - Check: agent
  - Given a technical spec that omitted a found pattern or caller
  - When Ready to implement or Missing — docs runs
  - Then Missing mirror or callers flags that miss

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/tech-spec-precision/` exits 0

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A2.1–A2.3 | agent | Close-out quotes the new Ready and Missing rows |
| Tier verify | automated | This folder's validate exits 0 |

**Ask-before:** —

### Close-out

- Verified: A2.1 Ready rows — Loose wire contract / Missing branch evidence / Empty pin / Missing mirror or callers with Pass when from R5 (quality flags) at design-quality.md L35–L38. A2.2 Missing — docs same four names with Flag when from R5 (quality flags) at analysis-checklist.md L38–L41. A2.3 Missing mirror or callers Flag when: "A found pattern or caller has no Mirror or Update callers callout" (analysis-checklist.md L41); matching Ready Pass when at design-quality.md L38. Tier verify: validate exit 0 (re-run after Close-out cite fix).
- Deviations: Review fail 2026-12-04 — Close-out path cites used `R5 (…md …)` form and collided with R5 (quality flags); rewritten to cite R5 (quality flags) plus plain path refs.
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —
