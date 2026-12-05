# Auto-continue until ready to implement

## Proposal

- **What:** An opt-in session mode that keeps the spec workflow moving from wherever it is until the folder is ready to implement.
- **Why:** Authors who want a fast path should not hit soft “continue?” stops when nothing actually needs a person.

Today each stage often pauses for confirmation even when there are no open questions. This mode lets the parent agent keep going through create, tech promote, and implementation phases in one run. It still stops when any open question exists, or when a hard human need appears. It never starts implement on its own.

## Out of scope

- Auto-implement or auto-archive
- Surprise source-control actions (branches, worktrees, or commits) unless the author asks in that conversation
- Changing the default interactive path when auto-continue is off
- Requiring subagents on hosts that lack them — same-session fallback stays valid
- Turning `/spec audit` into a write stage; audit may only offer to start auto-continue

## Goals and acceptance criteria

### G1 (session opt-in) — Opt-in lasts for this run only

- The author can turn on auto-continue for the current session via a create-time ask, clear wording on another `/spec` action, or an audit offer.
- Ordinary create and `/spec create spec for` (feature / bugfix) MUST offer a Fixed-choice auto-continue ask unless the author already opted in with clear wording in this run.
- Default choice is the interactive path (stop after Design + starter root as today). Auto-continue is opt-in, not the recommended default.
- `create epic` does not ask — epics have no pre-implement runway.
- No new durable frontmatter flag stores the opt-in.
- Progress and the folder docs stay the only durable state.

### G2 (resume anywhere) — Continue from the folder’s current stage

- Auto-continue works from mid-create through design, tech, and plan.
- It resumes from current Progress and chains the next legal stages until the folder is ready to implement.
- Soft `/spec next` “continue?” confirms are skipped while the session opt-in is active.
- Promote **propose → wait for approve/edit** gates (tech promote and phase promote) are the same class of soft stop: under opt-in, when no open questions remain, skip that wait — the session opt-in settles the proposal. The parent MAY still show the proposed shape in chat as progress, but MUST NOT pause for a separate approve before writing.
- Default interactive path (opt-in off) keeps those waits unchanged.

### G3 (open questions stop) — Any open question stops the run

- If Design, Tech, or root has any open question, auto-continue stops and surfaces each item.
- The run does not silently promote or chain past those questions.
- Soft-promote-confirm that would proceed while open questions remain is NOT used under auto-continue — list the questions and halt (G3 (open questions stop) wins over soft-promote-past-Qs).
- After the author resolves them, they may opt in again to resume from the new stage.

### G4 (careful design asks) — Ask only what Design truly needs

- Under auto-continue, create asks clarifying questions carefully before writing or chaining further.
- Prefer settling answers in the session over recording open questions that would halt later stages.
- Do not invent filler questions that block the runway.

### G5 (coordinator shape) — Parent owns chaining; subagents stay optional helpers

- The parent coordinator owns session opt-in and stage chaining.
- Subagents may run where isolation already helps (for example the promote cold-reader), with same-session fallback when Task or subagent tools are missing.
- Create and promote stay under that parent plan; this is not a thin one-subagent-per-stage dispatcher.
- Under auto-continue, unresolved cold-reader ask-person findings halt the chain like open questions (D7 (cold-reader ask-person stops)).

### G6 (audit offer) — Full audit may offer the same runway

- A full `/spec audit` on a pre-implement folder may offer to start session auto-continue when the folder can still advance and no open questions remain.
- When any open question remains at audit time, withhold the offer — do not arm a runway that G3 (open questions stop) would halt immediately.
- When Critical findings make advancing unsafe, show the verdict and offer only with an explicit “continue anyway” confirm (D9 (critical continue anyway)).
- Audit itself stays read-only until the author accepts that offer.
- On accept, chaining follows G2 (resume anywhere) from the folder’s current stage.

## Users and context

- **Primary user:** An author driving `/spec` who wants fewer soft stops.
- **When:** During create, promote, `/spec next`, or after a full audit while the folder is still pre-implement.
- **Who may do this:** Anyone who can run the spec skill in the session; opt-in is explicit per run.

## User journeys

### Fast path from create

Starting point: The author starts or resumes create (ordinary or create-spec-for). They have not yet opted in with clear wording.

1. During create (after Kind / home / must-asks are settling, before or with Chat design approval), the parent offers a Fixed-choice: keep going until ready to implement (auto-continue), or stop after Design + starter root (interactive — default).
2. On interactive: create finishes as today; no chaining.
3. On auto-continue: the parent echoes that mode is on for this run, asks only the clarifying questions Design still needs, then writes Design and the starter root with no open questions.
4. Tech promote and implementation phases run without soft continue confirms and without propose-approve waits (no open questions left — see G2 (resume anywhere) / G3 (open questions stop)).
5. The run stops when the folder is ready to implement and reports that next step.

End state: Interactive → design-stage folder as today. Auto-continue → `progress` is `plan` (or equivalent ready-for-implement), with no open questions left unaddressed by a stop.

Goes wrong when:

- An open question is recorded — G3 (open questions stop) halts the chain and lists it.
- A hard human need appears (missing conventions that block writing, unlock conflict, or similar) — the parent stops and asks.
- The author already said auto-continue in the opening message — skip the Fixed-choice; do not ask twice.

Covers: G1 (session opt-in), G2 (resume anywhere), G4 (careful design asks), G5 (coordinator shape), D6 (create asks)

### Resume mid-pipeline

Starting point: The folder is already at tech or plan-adjacent Progress, and the author opts in.

1. The parent reads current Progress and open questions.
2. If any open question exists, it stops and lists them.
3. Otherwise it runs the next legal stage work through implementation phases.
4. It stops before implement.

End state: Ready to implement, or stopped on an open question / hard need.

Goes wrong when:

- Soft confirms or promote propose-approve waits would have been the only pause — those are skipped under opt-in; see G2 (resume anywhere).

Covers: G2 (resume anywhere), G3 (open questions stop)

### Audit offers auto-continue

Starting point: The author runs a full audit on a pre-implement folder.

1. Audit reports findings as today (read-only).
2. When the folder can still advance toward implement and no open questions remain, audit offers session auto-continue. When any open question remains, withhold the offer (D8 (audit withholds when questions remain)).
3. On accept, the parent chains from the current stage under the same stop rules.
4. On decline, nothing is written beyond the audit report in chat.

End state: Either unchanged after a declined or withheld offer, or advanced under G2 (resume anywhere).

Goes wrong when:

- Critical audit findings mean advancing would be unsafe — show the verdict; the auto-continue path requires an explicit “continue anyway” confirm (D9 (critical continue anyway)). Do not hide the verdict behind a bare continue prompt.

Covers: G6 (audit offer), G3 (open questions stop), D8 (audit withholds when questions remain), D9 (critical continue anyway)

## Problem and current behaviour

**In short:** Soft stage confirms and a create/audit subagent ban keep the default path safe, but they also force vibe-oriented authors to babysit every gate.

- **Soft stops.** `/spec next` asks to continue even when there are no open questions. Tech and phase promote also wait for approve/edit of the proposed shape before writing — same soft class when nothing needs a person.
- **No auto pipeline.** After Design approval, the skill must not auto-invoke tech or plan unless this opt-in says otherwise.
- **Subagents today.** Serial implement already uses a coordinator; create and audit must not spawn subagents except where this feature narrows that bound for isolation helpers.

## Constraints

- **Preserve.** With auto-continue off, today’s interactive confirms and create/audit subagent bounds stay as they are.
- **No surprise SCM.** Branches, worktrees, and commits still need an explicit ask in the conversation.
- **Host fallback.** Same-session mode must work when subagent tools are absent.
- **Stop before implement.** Ready for implementation is the end of the runway (see D4 (stop before implement)).

## Decisions

### D1 (parent coordinator) — Parent owns opt-in and chaining

- **Date:** 2026-12-05 · **Area:** runtime shape
- **Why:** Matches serial implement’s coordinator pattern and keeps create question-careful in one session.
- **Rejected:** Thin dispatcher with one fresh subagent per stage; same-session-only with no subagent helpers

### D2 (session-only opt-in) — No durable auto-continue flag

- **Date:** 2026-12-05 · **Area:** persistence
- **Why:** Progress and docs remain the status home; a sticky flag would surprise later sessions.
- **Rejected:** Root frontmatter flag; project-convention default that auto-continues unless opted out

### D3 (any question stops) — Every open question halts the run

- **Date:** 2026-12-05 · **Area:** stop rules
- **Why:** Authors want a hard, simple rule: if a person must answer, the vibe path stops.
- **Rejected:** Stop only on high-priority questions

### D4 (stop before implement) — Runway ends when phases are ready

- **Date:** 2026-12-05 · **Area:** scope
- **Why:** Implement stays an explicit human (or later) choice; this feature only removes soft pre-implement stops.
- **Rejected:** Auto-implement after phases exist

### D5 (promote waits are soft) — Propose-approve does not harden under auto-continue

- **Date:** 2026-12-05 · **Area:** stop rules
- **Why:** Aligning tech and phase promote on propose → wait → write must not reintroduce babysitting on the vibe path. Those waits stay default-path safety; under session opt-in with no open questions they skip like `/spec next` continue confirms. Open questions still hard-stop (D3 (any question stops)); archive and implement stay out of scope.
- **Rejected:** Treating promote propose-approve as a hard human need that always blocks auto-continue

### D6 (create asks) — Create offers session auto-continue; chat remains valid elsewhere

- **Date:** 2026-12-05 · **Area:** opt-in surfaces
- **Why:** A create-time Fixed-choice makes the runway obvious without a durable flag. Authors who never read stage docs still see the option once per new feature/bugfix folder. Mid-pipeline and audit keep chat/offer surfaces for resume.
- **Surfaces:** (1) Fixed-choice on ordinary create and create-spec-for unless already opted in this run; (2) clear wording on `/spec next` / promote / resume; (3) audit offer (G6 (audit offer)); (4) chat cancel (“stop” / “pause auto-continue”) ends the mode for this run; (5) after a G3 (open questions stop) halt, resolving questions does not re-arm — opt in again.
- **Rejected:** Frontmatter or README default; create-epic ask; recommending auto-continue as the Fixed-choice default; inventing a separate “prevent” marker while default is interactive

### D7 (cold-reader ask-person stops) — Ask-person findings halt like open questions

- **Date:** 2026-12-05 · **Area:** stop rules
- **Why:** Ask-person cold-reader findings are the same class of human need as open questions. Auto-applying only tighten-docs / safe-local and chaining past them would hide blockers the author must settle.
- **Rejected:** Under auto-continue, apply only tighten-docs / safe-local and keep chaining while ask-person findings remain unresolved

### D8 (audit withholds when questions remain) — No auto-continue tease when Qs already exist

- **Date:** 2026-12-05 · **Area:** audit offer
- **Why:** Offering a runway that G3 (open questions stop) would halt on the next tick wastes a confirm. Withhold until questions are cleared; the author can opt in again after.
- **Rejected:** Offer auto-continue anyway, then stop-and-list on accept under the same open-question halt rule

### D9 (critical continue anyway) — Critical audit needs an explicit override

- **Date:** 2026-12-05 · **Area:** audit offer
- **Why:** Critical findings must stay visible, but authors who understand the risk may still want the runway. A dedicated “continue anyway” confirm keeps the verdict honest without a silent bare continue.
- **Rejected:** Always offer after the verdict with no extra confirm; withhold entirely until a separate override path; hide Critical behind a generic continue prompt

## Notes

- **Source idea.** From `spec_docs/todos.md` (vibe-coders delight / automate until ready for implementation).
- **Related bound.** Relaxes **No auto pipeline** only under explicit session opt-in; default path unchanged.
- **Promote gates.** Keep default-path propose → wait → write on tech and phase promote. Auto-continue must skip those waits when G3 (open questions stop) does not fire — do not let stage soft-promote-past-Qs undermine G3 (open questions stop).
- **Discoverability.** Create’s Fixed-choice is the primary teach moment; chat wording and audit remain for resume and review.
