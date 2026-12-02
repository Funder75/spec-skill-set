# Plan gate ok

## Proposal

- **What:** Fixture for post-plan gate Phases without a Status column
- **Why:** Mechanical check for progressive Phases, `phase_status`, and Code scope

Per-phase Status lives in `phase_status`, not the body table.

## Out of scope

- Design-stage Phases on this fixture
- Corpus rewrite

## Goals and acceptance criteria

### G1 (fixture goal) — Exists for validate

- One goal so the folder is a valid lean Design.

## Users and context

- **Primary user:** Validate script
- **When:** Fixture run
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
