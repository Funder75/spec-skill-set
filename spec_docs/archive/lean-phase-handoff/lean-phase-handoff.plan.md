# Lean phase handoff — implementation plan

Phases for [lean-phase-handoff.spec.md](./lean-phase-handoff.spec.md).

**Status values:** `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

| Phase | Status | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- |
| **1** | Done | Implement dispatch lean | Low | automated | — | — |

## Phase 1 — Implement dispatch lean

**Tracker phase:** n/a

**Goal:** Implement handoff cites Design and plan paths by default; the phase brief keeps control fields and path-cites content including Approach; Close-out prefers path-first evidence; Tracker / SKILL / plan notes stay aligned.

**Covers:** G1 (cite design), G2 (lean packet), R1 (cite design), R2 (control brief), R3 (approach cite), R4 (path-first close-out), R5 (semantics preserve), R6 (brief parity), D1 (cite and dispatch)

**Read first:**

- [lean-phase-handoff.spec.md › Technical notes › Rules](./lean-phase-handoff.spec.md#rules)
- [lean-phase-handoff.spec.md › D1 (cite and dispatch)](./lean-phase-handoff.spec.md#d1-cite-and-dispatch--cite-and-dispatch-lean-for-implement-handoff)

**Tier:** Low — settled MUST rules with named land-ins; D1 (cite and dispatch) already chose the shape

**Close:** automated

**Not in this phase:** Rewriting historical plans in other repos; changing Close / Gates / Pre-flight / Awaiting sign-off semantics beyond G1 (cite design) / G2 (lean packet); reopening S8 (code-close plan) Approach closeness; changing S3 (lean structure) Trace shape; a durable brief file; Superpowers-scale dumps or a second peer implement skill

**Deliverables:**

- `skills/spec/stages/implement.md` — extend: Preconditions default read set = active phase + Read first + Open-questions Blocks scan; open Design only when cited; Phase brief keeps control fields and path-cites Goal / Deliverables / Done when / Approach; Close-out path-first for automated and agent Gates (excerpts for failures / Blocked / no artifact)
- `skills/spec/SKILL.md` — extend: implement read-set matches cite Design (no mandatory whole-Design pass every phase)
- `skills/spec/templates/implementation-plan.md` — extend: Read first / Close-out author notes so handoff cites Design and plan paths instead of restating accepted Design prose
- `skills/spec/stages/plan.md` — extend: handoff emit notes when brief cites change (Approach path cite; content fields as cites)
- `skills/spec/stages/linear-sync/tracker-phases.md` — extend: Tracker Phase body parity with the updated Phase brief field list (R15 (cloud ready body))

**Approach** (advisory):

1. In `skills/spec/stages/implement.md` › Preconditions step 3, replace the mandatory whole-Design read with the active phase, **Read first**, and the Open-questions Blocks scan. Require opening Design only when Read first, Covers, scenario Trace, or Blocks cite it. Keep Medium / High tier extras that already point at linked tech and failure modes (R1 (cite design)).
2. In the same file › Phase brief, keep control fields in the brief body. Change Goal, Deliverables, and Done when from pasted prose to plan-path cites (phase heading or anchors). Add Approach as a required path cite to the plan phase Approach heading (R2 (control brief), R3 (approach cite)).
3. In implement Close-out / Gates evidence guidance, prefer path or artifact ref plus a one-line result for automated and agent rows. Keep redacted excerpts for verify failures, Blocked evidence, and when no artifact path exists. Do not change Close / Gates ownership semantics (R4 (path-first close-out), R5 (semantics preserve)).
4. In `skills/spec/SKILL.md` › Read only what this turn needs, align the implement bullet with the cite-Design read set.
5. In `skills/spec/templates/implementation-plan.md`, update Read first and Close-out author notes so implement handoff cites Design and plan paths instead of restating accepted Design.
6. In `skills/spec/stages/plan.md`, add or tighten handoff notes so emitted plans expect brief path cites (including Approach).
7. In `skills/spec/stages/linear-sync/tracker-phases.md` › Tracker Phase body, update the field list and shape so it stays in parity with the Phase brief in the same change (R6 (brief parity)).

**Do:**

```text
implement Preconditions → cite Design; no whole-Design default
Phase brief → control fields + path cites (incl. Approach)
Close-out → path-first; excerpts for fail / Blocked / no artifact
SKILL + plan template + plan.md + tracker-phases → same change
```

**Do not:** Paste Design prose into the brief; drop control fields; change Close / Gates / Pre-flight / Awaiting sign-off ownership; write a durable brief file under the folder; rewrite historical plans elsewhere.

### Acceptance scenarios

- [x] **A1.1 — Default read set cites Design**
  - Journey: —
  - Check: agent
  - Given `skills/spec/stages/implement.md` and `skills/spec/SKILL.md` after this phase
  - When an implement unit starts
  - Then the default read set is the active phase, Read first, and the Open-questions Blocks scan — not the whole Design every phase — and Design opens only when cited (G1 (cite design), R1 (cite design))

- [x] **A1.2 — Brief path-cites content including Approach**
  - Journey: —
  - Check: agent
  - Given `skills/spec/stages/implement.md` › Phase brief after this phase
  - When the parent builds a phase brief
  - Then control fields stay in the brief body, and Goal, Deliverables, Done when, and Approach are plan-path cites — not pasted Design prose (G1 (cite design), G2 (lean packet), R2 (control brief), R3 (approach cite))

- [x] **A1.3 — Close-out prefers path-first evidence**
  - Journey: —
  - Check: agent
  - Given implement Close-out guidance and the plan template Close-out notes after this phase
  - When an automated or agent Gates row is evidenced
  - Then Close-out prefers a path or artifact ref plus a one-line result, and redacted excerpts remain for failures, Blocked evidence, and when no artifact path exists (G2 (lean packet), R4 (path-first close-out))

- [x] **A1.4 — Tracker Phase body stays in brief parity**
  - Journey: —
  - Check: agent
  - Given `skills/spec/stages/linear-sync/tracker-phases.md` › Tracker Phase body after this phase
  - When the Phase brief field list changed
  - Then Tracker Phase body guidance matches that list in the same change (G2 (lean packet), R6 (brief parity))

### Done when

- [x] Tier verify passes (Project conventions in `spec_docs/README.md`)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low verify (`validate` on this folder) | automated | Close-out command result |
| A1.1–A1.4 | agent | Close-out note + path or artifact ref |

**Ask-before:** —

### Close-out

- Verified:
  - Low verify: pass — `/bin/sh skills/spec/scripts/validate spec_docs/lean-phase-handoff/` (exit 0)
  - A1.1: pass — `skills/spec/stages/implement.md` › Preconditions step 3 + `skills/spec/SKILL.md` › Read only what this turn needs §3 (cite-Design default read set)
  - A1.2: pass — `skills/spec/stages/implement.md` › Phase brief table (Goal / Deliverables / Done when / Approach = plan-path cite; control fields inline)
  - A1.3: pass — `skills/spec/stages/implement.md` › Session checklist Close-out + `skills/spec/templates/implementation-plan.md` › Close-out author note (path-first; excerpts for fail / Blocked / no artifact)
  - A1.4: pass — `skills/spec/stages/linear-sync/tracker-phases.md` › Tracker Phase body (Goal / Deliverables / Done when / Approach path cites + Plan cites shape)
- Deviations: —
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —
