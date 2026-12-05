# Design only ok

## Proposal

- **What:** Fixture for design-stage root with quiet Proposal-led Design
- **Why:** Mechanical check for root-at-design, Code scope, and quiet Design

Quiet Design opens on Proposal with no Kind, Source, or tracker urls above the fold.

## Out of scope

- Plan or Phases on this fixture
- Corpus migration

## Goals and acceptance criteria

### G1 (fixture goal) — Exists for validate

- One goal so the folder is a valid lean Design.

## Users and context

- **Primary user:** Validate script
- **When:** Fixture run
- **Who may do this:** CI / agent verify

## User journeys

### Review Design alone

Starting point: A reviewer opens Design only.

1. They read Proposal, Out of scope, and goals.
2. They do not need Kind, Source, or tracker urls above the fold.

End state: Scope is clear from Design alone.

Goes wrong when:

- Routing chrome returns above the Proposal

Covers: G1 (fixture goal)
