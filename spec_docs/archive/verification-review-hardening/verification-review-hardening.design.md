# Verification review hardening

## Proposal

- **What:** Tighten when agent-owned checks are allowed, catch stale landing paths before coding harder phases, and give the review subagent a five-point rubric.
- **Why:** Prose agent self-checks, throwaway manual runs, and a broad review prompt let weak tests, scope drift, and close-out mismatches slip through.

Executable logic must use committed automated tests. Agent checks stay for prose or observable artifacts with reproducible evidence. Medium and High phases confirm landing paths and symbols still match the tree before edits. Every implementation review scores the unit against a five-point rubric before Ready or Done.

- **Who and when:** Spec authors promoting phases, and agents implementing or reviewing one phase at a time.

## Out of scope

- Adding a second review subagent or dual-reviewer loop.
- Whole-spec archive converge. That belongs to S5 (validate and converge).
- Mandatory global test-driven development when Project conventions do not ask for it.
- Changing the cold-reader promote gates. Those belong to S3 (ambiguity gate).
- Restoring Deliverables or a Code scope table.

## Goals and acceptance criteria

**In short:** Automated tests own executable checks. Medium and High catch drift before code. Reviews use a five-point rubric.

### G1 (automated check bar) — Executable logic uses committed automated tests, not prose agent checks

Source: implementation-rigor-epic › S4 (verification hardening)

- Rules and scripts that change executable behaviour require committed automated tests.
- `Check: agent` stays for prose or observable artifacts, with reproducible Close-out evidence.
- Throwaway manual runs do not satisfy executable-logic gates.
- Plan stage and design-quality guidance constrain when owner `agent` is allowed.

### G2 (pre-code drift) — Medium and High phases confirm landing paths before writing code

Source: implementation-rigor-epic › S4 (verification hardening)

- Before editing code on Medium or High phases, implement confirms each Lands in path and named symbol still matches the working tree.
- Stale paths or missing symbols stop the phase until the packet is fixed or an explicit Close-out departure is recorded (see D1 (hard stop drift)).
- Low phases keep today's lighter pre-code bar.

### G3 (review rubric) — Every implementation review scores five concrete points

Source: implementation-rigor-epic › S4 (verification hardening)

- The review subagent evaluates: diff versus Lands in lines, rule-by-rule compliance, out-of-scope boundaries, test assertion quality, and close-out integrity.
- A phase is not marked Ready or Done until that five-point review passes (or fails into the existing autofix / Blocked path).
- Implement stage and analysis-checklist name the rubric so it is not optional review prose.

## User journeys

n/a — this work changes skill stages and quality guidance for authors and agents, not a product UI.

## Constraints

- **Preserve.** Exactly one review subagent per unit. No dual-reviewer loop.
- **Preserve.** Lands in lines on the technical spec stay the single binding file contract.
- **Scope.** Touch `stages/plan.md`, `stages/implement.md`, `design-quality.md`, and `analysis-checklist.md` (plus related pointers as needed).
- **No TDD mandate.** Do not require red-before-green globally unless Project conventions already say so.

## Concerns

- **Over-narrow agent checks.** Authors may push every visual check to human. If left: Close stays human too often and serial implement stalls. G1 (automated check bar) must keep observable layout and copy on `agent` with evidence.
- **Rubric as checkbox theatre.** Reviewers may tick five labels without reading assertions. If left: G3 (review rubric) looks done while weak tests still pass. Analysis-checklist must flag empty or tautological assertions.

## Decisions

### D1 (hard stop drift) — Pre-code Lands in miss stops until fixed or explicitly departed

- **Date:** 2026-12-05 · **Area:** Medium and High pre-code check
- **Why:** Soft warn-and-continue lets stale landing paths reach code and Close-out. A hard stop forces the packet or an explicit departure first.
- **Rejected:** Soft warn with a Close-out note only, then continue coding.
