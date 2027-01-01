# Tech emitted ok

## Proposal

- **What:** Fixture for emitted tech with compound scoped IDs
- **Why:** Mechanical check for root tech:emitted and dotted PhaseId

## Out of scope

- Production skill edits

## Goals and acceptance criteria

### G1 (fixture goal) — Exists for validate

- One goal so Design parses with tech siblings.

## Users and context

- **Primary user:** Validate script
- **When:** Fixture run
- **Who may do this:** CI / agent verify

## User journeys

### Review tech emit

Starting point: Validate runs on this folder.

1. They see compound cites accepted.
2. They see phase `1.1` accepted.

End state: Exit 0.

Covers: G1 (fixture goal)
