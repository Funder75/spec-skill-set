# Workflow template review — implementation plan

Phases for [workflow-template-review.spec.md](./workflow-template-review.spec.md).

**Status values:** `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Pre-flight

| Item | Kind | Answer | Asked from |
| ---- | ---- | ------ | ---------- |
| smart-home corpus root | access | `/Users/dan/Documents/smart-home/spec_docs` | 1 |
| combat-system-app corpus root | access | `/Users/dan/Documents/combat-system-app/spec_docs` | 1 |
| ems-frontend corpus root | access | `/Users/dafc/Work/enity/services/ems-frontend/spec_docs` | 1 |
| lumen corpus root | access | `/Users/dafc/Work/enity/services/lumen/spec_docs` | 1 |
| Missing corpora policy | access | Mark finding Evidence `unavailable` when root blank or unreadable (see R3 (cited findings)) | 1 |

## Progress overview

| Phase | Status | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- |
| **1** | Done | Corpus findings | High | automated | — | — |
| **2** | Done | Gate recommendations | High | human | 1 | — |
| **3** | Done | Backlog and todos | Medium | automated | 2 (needs sign-off) | — |

## Phase 1 — Corpus findings

**Tracker phase:** n/a

**Goal:** Cited findings cover redundancy, flow pain, audience mix, and UI timing for the reference corpus and prior skill archives.

**Covers:** G8 (corpus backlog), R1 (no skill edits), R2 (design baseline), R3 (cited findings)

**Read first:**

- [workflow-template-review.logic.md › R3 (cited findings)](./workflow-template-review.logic.md#r3-cited-findings)
- [workflow-template-review.logic.md › Deliverable shapes › Finding](./workflow-template-review.logic.md#finding)
- [workflow-template-review.logic.md › Findings](./workflow-template-review.logic.md#findings)
- [workflow-template-review.logic.md › Interactions with existing domain](./workflow-template-review.logic.md#interactions-with-existing-domain)
- [workflow-template-review.logic.md › Flow](./workflow-template-review.logic.md#flow)

**Tier:** High — user override; corpus-wide evidence quality and cross-source synthesis decide whether each finding is defensible

**Close:** automated

**Not in this phase:** Design / Tech / Implementation recommendation sections; Change backlog; `spec_docs/todos.md`; any edit under `skills/spec/`

**Deliverables:**

- `spec_docs/workflow-template-review/workflow-template-review.logic.md` — extend: fill Findings; tick Flow › Corpus synthesis when done
- Pre-flight corpus roots — read-only: cite paths under those roots when readable

**Approach** (advisory):

1. Read local skill archives `spec_docs/archive/reduce-spec-bloat/` and `spec_docs/archive/fewer-human-stops/`, plus `skills/spec/templates/` and `skills/spec/stages/` for friction examples (read-only).
2. For each Pre-flight corpus root with an Answer path, skim `spec_docs` for redundancy, flow, audience mix, and UI timing. Prefer a few strong cited findings over exhaustive dump.
3. Write each Finding with Title, Pattern, Evidence, Implication, and optional Related (full-form G/D ids). Use Evidence `unavailable` when the root is blank or unreadable.
4. Do not edit `skills/spec/` or the design overview body beyond what R2 (design baseline) allows.

### Acceptance scenarios

- [x] **A1.1 — Findings cite paths**
  - Journey: Run the investigation, step 2
  - Check: agent
  - Given Findings after this phase
  - When a reviewer opens each Finding
  - Then every Finding has Evidence with a concrete path or the literal `unavailable`, and Patterns cover redundancy, flow, audience, and ui-timing at least once each

- [x] **A1.2 — Prior skill work named**
  - Journey: Run the investigation, step 2
  - Check: agent
  - Given Findings that imply template or stage changes already touched by prior skill work
  - When those Findings are read
  - Then `reduce-spec-bloat` and/or `fewer-human-stops` are named where a recommendation would otherwise repeat them without saying what is still missing

- [x] **A1.3 — No skill edits**
  - Journey: —
  - Check: automated
  - Given the working tree for this phase
  - When Deliverables are complete
  - Then no file under `skills/spec/` was modified

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/workflow-template-review/` passes
- [x] Findings section is non-empty and matches the Finding field table
- [x] Flow › Corpus synthesis is checked

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| High verify command | automated | Close-out command result |
| A1.1 | agent | Close-out cites Finding Evidence lines |
| A1.2 | agent | Close-out cites archive name lines |
| A1.3 | automated | Close-out: no `skills/spec/` in diff |

**Ask-before:** —

### Close-out

- Verified:
  - `/bin/sh skills/spec/scripts/validate spec_docs/workflow-template-review/` passed on attempt 1 with exit 0.
  - A1.1 passed. Finding Evidence is at `workflow-template-review.logic.md` lines 184–189, 197–204, 212–218, and 226–234. Pattern lines 183, 196, 211, and 225 cover redundancy, flow, audience, and ui-timing.
  - A1.2 passed. Archive paths are named at `workflow-template-review.logic.md` lines 198–199. The remaining gap is stated after both archive names at line 205.
  - A1.3 passed. `git diff --name-only -- skills/spec/` returned no paths.
  - Failure mode 1, missing or invented Evidence and pattern gaps: checked every cited path while reading the corpus; all paths were readable, and all four required patterns are present.
  - Failure mode 2, repeating prior work: checked the flow finding against `reduce-spec-bloat` and `fewer-human-stops`; it names both and isolates the remaining gap.
  - Failure mode 3, skill modification: checked the scoped git diff; no file under `skills/spec/` changed.
  - Failure mode 4, unreadable external corpus: all four external roots were readable, so no `unavailable` Evidence was required.
  - Failure mode 5, incomplete shape or Flow: each finding has Title, Pattern, Evidence, Implication, and Related. Flow › Corpus synthesis is checked.
  - Required phase review passed. It reran validation with exit 0 and confirmed A1.1–A1.3 evidence.
- Deviations: 2026-11-21 — Tier raised from Medium to High at the user's request before implementation.
- Follow-ups: Phase 2 and Phase 3 remain Not started; this unit added findings only.
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Gate recommendations

**Tracker phase:** n/a

**Goal:** Design, Tech, and Implementation recommendation sections state audience, shape, friction, and backlog hooks under the settled decisions.

**Covers:** G1 (stakeholder design), G2 (ui pre-tech), G3 (easier workflow), G4 (less reread), G5 (visible flow), G6 (audience split), G7 (ai implementation), R4 (gate audiences), R5 (emit and change), R6 (plan closeness)

**Read first:**

- [workflow-template-review.logic.md › R4 (gate audiences)](./workflow-template-review.logic.md#r4-gate-audiences)
- [workflow-template-review.logic.md › R5 (emit and change)](./workflow-template-review.logic.md#r5-emit-and-change)
- [workflow-template-review.logic.md › R6 (plan closeness)](./workflow-template-review.logic.md#r6-plan-closeness)
- [workflow-template-review.logic.md › Deliverable shapes › Recommendation section](./workflow-template-review.logic.md#recommendation-section)
- [workflow-template-review.logic.md › Design recommendation](./workflow-template-review.logic.md#design-recommendation)
- [workflow-template-review.logic.md › Tech recommendation](./workflow-template-review.logic.md#tech-recommendation)
- [workflow-template-review.logic.md › Implementation recommendation](./workflow-template-review.logic.md#implementation-recommendation)
- [workflow-template-review.logic.md › Findings](./workflow-template-review.logic.md#findings)

**Tier:** High — user override; audience separation and gate boundaries decide whether the three proposals satisfy the settled model

**Close:** human

**Not in this phase:** Change backlog rows; `spec_docs/todos.md`; skill/template edits

**Deliverables:**

- `spec_docs/workflow-template-review/workflow-template-review.logic.md` — extend: fill Design, Tech, and Implementation recommendation sections; tick matching Flow items
- [workflow-template-review.spec.md](./workflow-template-review.spec.md) — extend only if gaps need new D or Q items (see R2 (design baseline))

**Approach** (advisory):

1. Draft Design recommendation for non-technicals first: skim path, optional wireframes in Design when UI exists, Design fairly readonly after Tech (see D4 (audience by gate), D5 (wireframes optional), D9 (design readonly after promote)). Include how Flow visibility shows up for humans (see G5 (visible flow), D8 (flow at tech create)).
2. Draft Tech recommendation: human + agent surfaces, tech-only UI, Doc index Present? as sibling contract (drop Depth), diff-only, agent-note shape (see D6 (emit at promote), D10 (emit flags), D11 (diff only), D12 (agent note shape)).
3. Draft Implementation recommendation: mainly agent-facing; land-in paths + ordered steps; short sketches OK; no large code blocks (see D7 (plan code closeness)).
4. Each section includes Audience, Shape, Friction, and Backlog hooks. Point hooks at intended follow-up names; do not implement them here.
5. Stop for human accept of Design recommendation usability (stakeholder journey).

### Acceptance scenarios

- [x] **A2.1 — Design usable for non-technicals**
  - Journey: Stakeholder reviews proposed Design shape, step 2
  - Check: human
  - Given Design recommendation after this phase
  - When a non-technical reviewer skims it without opening logic rules tables or plan Gates
  - Then they can judge scope, journeys, and UI/wireframe placement before Tech, and the proposal does not lead with agent scaffolding

- [x] **A2.2 — UI sits in Design when UI exists**
  - Journey: Stakeholder reviews proposed Design shape, step 2
  - Check: agent
  - Given Design recommendation
  - When the recommended work has a UI
  - Then layout intent and optional wireframes are placed in Design; Tech is limited to tech-only UI detail (D5 (wireframes optional))

- [x] **A2.3 — Tech emit and change model**
  - Journey: Run the investigation, step 3
  - Check: agent
  - Given Tech recommendation
  - When it is read against R5 (emit and change)
  - Then it recommends Doc index Present? over Depth, diff-only change awareness, and the D12 (agent note shape) callout vs subsection split

- [x] **A2.4 — Implementation stays under Superpowers ceiling**
  - Journey: Run the investigation, step 3
  - Check: agent
  - Given Implementation recommendation
  - When plan closeness is checked
  - Then land-in paths and ordered steps are required, short sketches are allowed, and large code blocks are forbidden (D7 (plan code closeness))

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/workflow-template-review/` passes
- [x] Design, Tech, and Implementation recommendation sections each have Audience, Shape, Friction, and Backlog hooks
- [x] Flow items for those three recommendations are checked

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| High verify command | automated | Close-out command result |
| A2.1 | human | Person accept recorded in Close-out |
| A2.2–A2.4 | agent | Close-out cites recommendation headings |

**Ask-before:** —

### Close-out

**In short:** Required review passed. The person accepted A2.1. Phase 2 is Done.

- Verified:
  - **Review fix:** The Gate now says High verify command at line 195. Design lines 240–243 add D8 (flow at tech create), D9 (design readonly after promote), and `Generated Tech-creation flow`.
  - **Validation:** `/bin/sh skills/spec/scripts/validate spec_docs/workflow-template-review/` passed after the bounded fix with exit 0.
  - **A2.1:** Person accepted the Design recommendation for non-technical review on 2026-11-21.
  - **A2.2:** Design recommendation lines 240–243 place layout intent and optional wireframes before Tech. Tech recommendation lines 247–250 reserve technical UI detail.
  - **A2.3:** Tech recommendation lines 247–250 use Doc index `Present?`, drop Depth, default to diff-only awareness, and split agent notes.
  - **A2.4:** Implementation recommendation lines 253–256 require paths and ordered steps, allow short sketches, forbid large blocks, and limit detail.
  - **Failure mode 1:** Design recommendation lines 240–243 cover stakeholder review, generated Tech-creation flow, and the accepted, fairly readonly Design baseline.
  - **Failure mode 2:** Tech recommendation lines 247–250 cover `Present?`, no Depth, technical UI, diff-only awareness, and both agent-note shapes.
  - **Failure mode 3:** Implementation recommendation lines 253–256 cover paths, ordered steps, short sketches, the large-block ban, and the Superpowers ceiling.
  - **Failure mode 4:** All four fields appear under each recommendation at lines 240–256. The three Flow items are checked at lines 21–23.
  - **Failure mode 5:** `git diff --name-only` lists only the logic and plan documents scoped to Phase 2.
  - **Required review:** The same reviewer passed the bounded re-check. The High Gate, D8 (flow at tech create), D9 (design readonly after promote), stable backlog hook, and validation evidence are present.
- Deviations: 2026-11-21 — Tier raised from Medium to High at the user's request before implementation.
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —

## Phase 3 — Backlog and todos

**Tracker phase:** n/a

**Goal:** An ordered change backlog is ready for follow-up specs, and absorbed loose todos lines are removed.

**Covers:** G8 (corpus backlog), R1 (no skill edits), R7 (ordered backlog), R8 (todos absorb)

**Read first:**

- [workflow-template-review.logic.md › R7 (ordered backlog)](./workflow-template-review.logic.md#r7-ordered-backlog)
- [workflow-template-review.logic.md › R8 (todos absorb)](./workflow-template-review.logic.md#r8-todos-absorb)
- [workflow-template-review.logic.md › Deliverable shapes › Backlog row](./workflow-template-review.logic.md#backlog-row)
- [workflow-template-review.logic.md › Change backlog](./workflow-template-review.logic.md#change-backlog)
- [workflow-template-review.logic.md › Design recommendation](./workflow-template-review.logic.md#design-recommendation)
- [workflow-template-review.logic.md › Tech recommendation](./workflow-template-review.logic.md#tech-recommendation)
- [workflow-template-review.logic.md › Implementation recommendation](./workflow-template-review.logic.md#implementation-recommendation)

**Tier:** Medium — user override; backlog ordering and selective todo cleanup require cross-checking the recommendation hooks

**Close:** automated

**Not in this phase:** Rewriting Findings or recommendation prose except backlog-hook name fixes; any `skills/spec/` edit

**Deliverables:**

- `spec_docs/workflow-template-review/workflow-template-review.logic.md` — extend: fill Change backlog; tick Flow › Change backlog and Todos cleanup
- `spec_docs/todos.md` — remove: loose lines absorbed by G1 (stakeholder design) and G2 (ui pre-tech) only

**Approach** (advisory):

1. Turn each recommendation's Backlog hooks into ordered rows (Order, Kind, Name, Depends on, Touches). Kind is `spec` or `task`.
2. Ensure no row schedules skill edits inside this folder's phases (see R7 (ordered backlog)). Tracker/status/converge items stay backlog-only if present.
3. Remove only the absorbed stakeholder-readable / wireframe todos lines; leave other todos intact (see R8 (todos absorb)).
4. Do not run `./scripts/update-user-spec-skill.sh` or edit `skills/spec/`.

### Acceptance scenarios

- [x] **A3.1 — Ordered backlog ready**
  - Journey: Run the investigation, step 4
  - Check: agent
  - Given Change backlog after this phase
  - When a maintainer wants to open follow-up work
  - Then every row has Order, Kind (`spec` or `task`), Name, Depends on, and Touches, and no row tells this folder to edit `skills/spec/`

- [x] **A3.2 — Absorbed todos removed**
  - Journey: Run the investigation, step 4
  - Check: agent
  - Given `spec_docs/todos.md` after this phase
  - When stakeholder-readable specs and integrated wireframe loose lines were absorbed
  - Then those lines are gone and unrelated todos lines remain

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/workflow-template-review/` passes
- [x] Change backlog has at least one ordered row and matches the Backlog row field table
- [x] Flow › Change backlog and Todos cleanup are checked
- [x] Other markdown updated per Documenting changes (todos absorb only)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Medium verify command | automated | Close-out command result |
| A3.1 | agent | Close-out cites backlog rows |
| A3.2 | agent | Close-out cites todos diff |

**Ask-before:** —

### Close-out

**In short:** Phase 3 filled the ordered backlog and confirmed absorbed todos cleanup. Required review passed. Phase 3 is Done.

- Verified:
  - **Validation:** `/bin/sh skills/spec/scripts/validate spec_docs/workflow-template-review/` passed with exit 0.
  - **A3.1:** Change backlog rows 1–8 at `workflow-template-review.logic.md` lines 263–325 each have Order, Kind (`spec`), Name, Depends on, and Touches. No row schedules skill edits inside this folder.
  - **A3.2:** Absorbed stakeholder-readable and wireframe todos lines were already removed in commit `ab92047` when this folder was created. Current `spec_docs/todos.md` has no those lines; unrelated todos remain. Flow › Todos cleanup is checked.
  - **Failure mode 1, incomplete backlog shape:** Checked all eight rows against the Backlog row field table; every field is present.
  - **Failure mode 2, skill edits in this folder:** `git diff --name-only -- skills/spec/` returned no paths.
  - **Failure mode 3, over-deleting todos:** Only the two absorbed lines were confirmed gone; other todos sections remain.
  - **Required review:** Independent review passed. Validation exit 0; backlog shape, R1 (no skill edits) / R7 (ordered backlog) / R8 (todos absorb), and A3.1–A3.2 evidence confirmed.
- Deviations: 2026-11-21 — Tier raised from Low to Medium at the user's request before implementation. Gates row updated to Medium verify command.
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —

## Risks

- **External corpora missing.** ems-frontend and lumen may be unreadable. Mitigation: Pre-flight blanks → Evidence `unavailable`; do not invent citations (R3 (cited findings)).
