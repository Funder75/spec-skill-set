# Phase id fail

## Proposal

- **What:** Expected-fail fixture for dotted phase-id string matching and scenario prefix
- **Why:** Prove validate treats `1.1` and `1.10` as distinct and requires `A` + phase id + ordinal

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

1. They see unknown Depends on `1.10` when only phase `1.1` exists.
2. They see scenario `A1.1` rejected under phase `1.1`.

End state: Exit non-zero with those finding classes.
