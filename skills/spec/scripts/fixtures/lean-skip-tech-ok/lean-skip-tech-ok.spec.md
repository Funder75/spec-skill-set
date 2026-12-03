# Lean skip tech ok

## Proposal

- **What:** Fixture for a lean packet that skips technical docs with no Present? table
- **Why:** Mechanical check for Flow Tech docs n/a, no Design fold, and a thin plan

Quiet Design stays free of folded technical notes, and the folder skips straight from Design to Plan.

## Out of scope

- Standalone technical or UI sibling files
- Historical Present? tables or Depth lines

## Goals and acceptance criteria

### G1 (fixture goal) — Skip-tech folder validates cleanly

- One goal so the folder is a valid lean Design without folded notes.

## Users and context

- **Primary user:** Validate script
- **When:** Fixture run
- **Who may do this:** CI / agent verify

## User journeys

### Skip tech on a lean packet

Starting point: An author creates a small feature that does not meet the tech emit bar.

1. They write a quiet Design with no folded technical notes.
2. They mark Flow Tech docs as n/a on the gate and emit a thin plan.

End state: The folder validates cleanly at plan stage with no technical sibling.

Goes wrong when:

- A gate reintroduces a Present? section or a folded Technical notes block appears on Design

Covers: G1 (fixture goal)
