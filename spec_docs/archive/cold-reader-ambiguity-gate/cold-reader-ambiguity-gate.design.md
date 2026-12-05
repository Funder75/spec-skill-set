# Cold-reader ambiguity gate

## Proposal

- **What:** Add a cold-reader ambiguity check before locking technical specs and implementation phases.
- **Why:** The same chat that wrote those docs fills gaps from memory, so a later implementer still has to guess.

Technical promote and phase promote must run a cold-reader pass against the written files alone. Findings go into three buckets: tighten the technical spec, ask a person, or mark a safe local choice. When subagents exist, that pass may use one read-only cold-reader; otherwise the parent runs the same checklist in-session.

- **Who and when:** Spec authors and coding agents finishing tech promote or phase promote, before coding starts.

## Out of scope

- Replacing human approvals at tech or phase promote.
- Runtime implementation review and the five-point rubric. Those belong to S4 (verification hardening).
- Editing application code during promote.
- Changing serial implement dispatch or the per-phase review subagent.
- Restoring Depth or a full-only builder check. The gate runs on every tech and phase promote (see D2 (both promotes)).

## Goals and acceptance criteria

**In short:** Promote re-reads written files cold. Guesses are triaged. Both host modes are documented.

### G1 (cold-reader pass) — Tech and phase promote run a cold-reader before stopping

Source: implementation-rigor-epic › S3 (ambiguity gate)

- Before Stop on technical promote, an explicit cold-reader pass evaluates the written technical sibling without relying on chat history.
- Before Stop on implementation-phase promote, the same kind of pass evaluates the written phases and linked technical contracts.
- Stage guidance in tech-specs, plan, and design-quality names that step so it is not optional self-review prose.

### G2 (three-bucket triage) — Remaining guesses are resolved before phase 1

Source: implementation-rigor-epic › S3 (ambiguity gate)

- Every cold-reader finding is sorted into one of three buckets: tighten the technical spec, record an open question for a person, or mark an explicit safe local choice.
- Findings are applied or recorded before phase 1 may start.
- The pass does not invent product scope. It only surfaces missing contracts, edges, and implementer guesses.

### G3 (host modes) — The skill documents subagent and same-session cold-reader modes

Source: implementation-rigor-epic › S3 (ambiguity gate)

- When Task or subagent tools exist, promote may spawn exactly one read-only cold-reader subagent for that pass.
- When they do not, the parent runs the same checklist in-session as a bound cold re-read.
- `SKILL.md` states that narrow promote exception. Create and audit still must not spawn subagents for other reasons.
- This supersedes the builder-check note in `spec_docs/todos.md` (see D3 (supersede todos)).

## User journeys

n/a — this work changes skill stages and quality guidance for authors and agents, not a product UI.

## Constraints

- **Preserve.** Human stage approvals stay. The cold-reader does not replace them.
- **Preserve.** Serial implement still uses the coordinator, fresh implementers, and one review subagent per unit.
- **Read-only.** The cold-reader may propose doc edits. It must not edit application code during promote.
- **Scope.** Touch `stages/tech-specs.md`, `stages/plan.md`, `design-quality.md`, and the `SKILL.md` subagent bound. Point the todos builder-check note at this work when implementation lands.

## Concerns

- **Same-session rationalization.** A parent that wrote the docs can still invent answers during the fallback. If left: G1 (cold-reader pass) looks done while gaps remain. Checklist discipline and three-bucket recording must keep the pass honest.
- **Subagent vs review confusion.** Authors may mix this promote pass with the per-phase implement review. If left: S4 (verification hardening) and this gate blur. Out of scope and G3 (host modes) keep the moments separate.

## Decisions

### D1 (optional subagent) — One read-only cold-reader when available; same-session fallback otherwise

- **Date:** 2026-12-05 · **Area:** promote host modes
- **Why:** Isolation helps when subagents exist, but promote must still work on hosts without them. Documenting both modes matches the epic outcome.
- **Rejected:** Same-session only (keeps the old promote bound but weakens isolation). Required subagent whenever available (more host variance and cost).

### D2 (both promotes) — Gate runs on tech promote and phase promote

- **Date:** 2026-12-05 · **Area:** when the pass runs
- **Why:** Depth and full-only builder checks are gone. Ambiguity still appears in both the technical sibling and the phase packets.
- **Rejected:** Tech-only or plan-only gate. Depth-gated full-only builder check from the old todos note.

### D3 (supersede todos) — This spec owns the builder-check backlog note

- **Date:** 2026-12-05 · **Area:** backlog ownership
- **Why:** The todos builder-check item and its bound conflict are the seed for this work. Implementation should retire or retarget that note so it does not stay as a second source of truth.
- **Rejected:** Leaving the todos note as an independent open decision.

## Notes

- **Per-phase review stays separate.** After code, implement already runs one review subagent per unit. This gate is the pre-code pass at promote. Rubric hardening stays with S4 (verification hardening).
- **Three buckets match the Superpowers builder-check piles.** Answered already → already in the docs. Minor → safe local choice. Theirs → open question for a person. Tighten-tech is the write-back path when the gap belongs in the technical sibling.
