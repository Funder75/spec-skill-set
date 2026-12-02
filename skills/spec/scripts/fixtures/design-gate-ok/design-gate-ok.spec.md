# Design gate ok

## TL;DR

- **What:** Fixture for design-stage gate with quiet Design
- **Why:** Phase 1 mechanical check for gate-at-design and quiet Design
- **v1 includes:** gate frontmatter Progress; no Phases; no Design routing chrome
- **v1 excludes:** plan; Phases table; corpus migration

## Problem and current behaviour

**In short:** Validate must accept a design-stage control-plane gate without inventing Phases.

- **Quiet Design.** Stakeholders open title and TL;DR with no Kind, Source, or tracker urls above the fold.

## Goals and acceptance criteria

### G1 (fixture goal) — Exists for validate

- One goal so the folder is a valid lean Design.

## Non-goals

- Plan or Phases on this fixture

## Users and context

- **Primary user:** Validate script
- **When:** Phase 1 fixture run
- **Who may do this:** CI / agent verify

## User journeys

### Review Design alone

Starting point: A reviewer opens Design only.

1. They read TL;DR, problem, and goals.
2. They do not need Kind, Source, or tracker urls above the fold.

End state: Scope is clear from Design alone.

Goes wrong when:

- Routing chrome returns above the TL;DR

Covers: G1 (fixture goal)

## Constraints

- **Preserve:** n/a
- **Security:** Never write secret values into the fixture

## Proposed solution

Ship a quiet Design plus a design-stage gate with frontmatter Progress and no Phases.

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| this repo only | fixtures | design-gate-ok validate fixture |

## Work split

1. **Fixture.** Covers G1 (fixture goal). Outcome: validate accepts the folder. Main surface: fixtures.
