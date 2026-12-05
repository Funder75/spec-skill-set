# Check paths fail

## Proposal

- **What:** Fail fixture for optional `--check-paths`
- **Why:** Prove missing extend Lands in paths fail only with the flag

## Out of scope

- Production skill edits

## Goals and acceptance criteria

### G1 (fixture goal) — Exists for validate

- One goal so Design parses. No Phases, so goal coverage stays quiet.

## Users and context

- **Primary user:** Validate script
- **When:** Fixture run
- **Who may do this:** CI / agent verify

## User journeys

### Path probe opt-in

Starting point: Validate runs on this folder.

1. Without `--check-paths`, exit 0.
2. With `--check-paths`, exit 1 naming the missing Lands in path.

End state: Flagged run fails; default stays clean.

Covers: G1 (fixture goal)
