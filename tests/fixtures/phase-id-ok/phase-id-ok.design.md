# Phase id ok

## Proposal

- **What:** Pass fixture for distinct dotted PhaseIds
- **Why:** Prove `1.1` and `1.10` stay distinct under validate

## Out of scope

- Production skill edits

## Goals and acceptance criteria

### G1 (fixture goal) — Exists for validate

- One goal so Design parses.

## Users and context

- **Primary user:** Validate script
- **When:** Fixture run
- **Who may do this:** CI / agent verify

## User journeys

### Distinguish dotted phases

Starting point: Validate runs on this folder.

1. They see phase `1.1` and `1.10` both accepted.
2. They see scenario prefixes match each phase.

End state: Exit 0.

Covers: G1 (fixture goal)
