# Plan gate ok

## TL;DR

- **What:** Fixture for post-plan gate Phases without a Status column
- **Why:** Phase 2 mechanical check for progressive Phases and `phase_status`
- **v1 includes:** gate frontmatter Progress + `phase_status`; body Phases without Status
- **v1 excludes:** corpus rewrite; premature Phases at design

## Problem and current behaviour

**In short:** Validate must accept a plan-stage control-plane gate with Phases and no Status column.

- **Status home.** Per-phase Status lives in `phase_status`, not the body table.

## Goals and acceptance criteria

### G1 (fixture goal) — Exists for validate

- One goal so the folder is a valid lean Design.

## Non-goals

- Design-stage Phases on this fixture

## Users and context

- **Primary user:** Validate script
- **When:** Phase 2 fixture run
- **Who may do this:** CI / agent verify

## User journeys

### Review gate Phases

Starting point: A reviewer opens the gate after plan write.

1. They read the Phases table without a Status column.
2. They read status from frontmatter `phase_status`.

End state: Glance and status home are split correctly.

Goes wrong when:

- A Status column returns on the body table

Covers: G1 (fixture goal)

## Constraints

- **Preserve:** n/a
- **Security:** Never write secret values into the fixture

## Proposed solution

Ship a quiet Design, a thin plan, and a plan-stage gate with Phases plus `phase_status`.

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| this repo only | fixtures | plan-gate-ok validate fixture |

## Work split

1. **Fixture.** Covers G1 (fixture goal). Outcome: validate accepts the folder. Main surface: fixtures.
