# Goal coverage fail

## Proposal

- **What:** Fail fixture for uncovered Design goals
- **Why:** Prove validate emits a goal-coverage finding

## Out of scope

- Production skill edits

## Goals and acceptance criteria

### G1 (orphan goal) — Exists but uncovered

- Defined under Goals and acceptance criteria and never named in Covers or Follow-ups.

## Users and context

- **Primary user:** Validate script
- **When:** Fixture run
- **Who may do this:** CI / agent verify

## User journeys

### Uncovered goal

Starting point: Validate runs on this folder.

1. They see a goal-coverage finding for G1 (orphan goal).

End state: Exit 1.
