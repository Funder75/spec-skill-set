# Phase id ok

## Proposal

- **What:** Pass fixture for coexisting dotted phases `1.1` and `1.10`
- **Why:** Prove validate string-matches PhaseId and accepts `A1.1.1` / `A1.10.1`

## Out of scope

- Historical Present?

## Goals and acceptance criteria

### G1 (fixture goal) — Exists for validate

- One goal so Design parses.

## Users and context

- **Primary user:** Validate script
- **When:** Fixture run
- **Who may do this:** CI / agent verify

## User journeys

### Review phase id fixture

Starting point: Validate runs on this folder.

1. They accept phases `1.1` and `1.10` as distinct.
2. They accept scenario ids `A1.1.1` and `A1.10.1`.

End state: Validate exits 0.
