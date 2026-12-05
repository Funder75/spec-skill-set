# Plan pending tech fail

## Proposal

- **What:** Fail fixture for plan progress with tech pending
- **Why:** Mechanical check for SL1/R2 (plan pending tech fail) finding

Quiet Design for the plan-pending-tech fail fixture.

## Out of scope

- Emitted tech sibling
- Production skill edits

## Goals and acceptance criteria

### G1 (fixture goal) — Plan pending tech fails

- One goal so the folder is a valid lean Design that still fails on tech pending.

## Users and context

- **Primary user:** Validate script
- **When:** Fixture run
- **Who may do this:** CI / agent verify

## User journeys

### Validate plan stage

Starting point: An author leaves tech pending after planning.

1. They set progress to plan with tech pending.
2. Validate emits a finding.

End state: Exit non-zero.

Goes wrong when:

- Design or archived progress incorrectly trips the same finding

Covers: G1 (fixture goal)
