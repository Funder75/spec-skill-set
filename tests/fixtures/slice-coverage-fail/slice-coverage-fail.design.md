# Slice coverage fail

## Proposal

- **What:** Fail fixture for uncovered tech slices
- **Why:** Prove validate emits a slice-coverage finding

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

### Uncovered slice

Starting point: Validate runs on this folder.

1. They see a slice-coverage finding for SL1 (orphan slice).

End state: Exit 1.

Covers: G1 (fixture goal)
