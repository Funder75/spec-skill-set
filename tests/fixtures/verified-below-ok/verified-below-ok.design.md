# Done completion fail

## Proposal

- **What:** Fail fixture for incomplete Done phases
- **Why:** Prove validate emits a done-completion finding

## Out of scope

- Production skill edits

## Goals and acceptance criteria

### G1 (fixture goal) — Exists for validate

- One goal so Design parses; covered by the phase Covers bullet.

## Users and context

- **Primary user:** Validate script
- **When:** Fixture run
- **Who may do this:** CI / agent verify

## User journeys

### Incomplete Done

Starting point: Validate runs on this folder.

1. They see a done-completion finding for phase 1.

End state: Exit 1.

Covers: G1 (fixture goal)

A sentence with a label at the end is fine (G1).
