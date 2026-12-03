# Vertical tech ok

## Proposal

- **What:** Fixture for compound scoped rule IDs and dotted sub-phases
- **Why:** Mechanical pass coverage for validate grammar after vertical tech

## Out of scope

- Corpus rewrite of historical fixtures

## Goals and acceptance criteria

### G1 (fixture goal) — Exists for validate

- One goal so the folder is a valid lean Design.

## Users and context

- **Primary user:** Validate script
- **When:** Fixture run
- **Who may do this:** CI / agent verify

## User journeys

### Review vertical tech fixture

Starting point: Validate runs on this folder.

1. They accept `.tech.md` with optional UI subsections (no separate `.ui.md`).
2. They accept dotted phase `1.1` and compound rule cites.

End state: Validate exits 0.

Goes wrong when:

- Compound IDs or dotted phases are rejected
