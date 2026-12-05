# Lean skipped ok

## Proposal

- **What:** Fixture for a lean packet that skips technical docs
- **Why:** Mechanical check for tech:skipped, no Design fold, and thin phases

Quiet Design stays free of folded technical notes, and the folder skips straight from Design to plan.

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
2. They set root `tech: skipped` and emit thin phases on the root.

End state: The folder validates cleanly at plan stage with no technical sibling.

Goes wrong when:

- A root reintroduces Flow or a folded Technical notes block appears on Design

Covers: G1 (fixture goal)
