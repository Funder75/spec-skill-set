# Phase id fail

## Proposal

- **What:** Expected-fail fixture for dotted PhaseId defects
- **Why:** Prove validate flags unknown Depends and bad scenario prefixes

## Out of scope

- Passing validate

## Goals and acceptance criteria

### G1 (fixture goal) — Exists for validate

- One goal so Design parses.

## Users and context

- **Primary user:** Validate script
- **When:** Expected-fail fixture run
- **Who may do this:** CI / agent verify

## User journeys

### Expect validate failure

Starting point: Validate runs on this folder.

1. They see unknown Depends on `1.10`.
2. They see scenario `A1.1` mismatched for phase `1.1`.

End state: Exit non-zero.

Covers: G1 (fixture goal)
