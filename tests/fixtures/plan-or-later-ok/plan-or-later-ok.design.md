# Plan or later ok

## Proposal

- **What:** Fixture for plan-stage root with Phases Status
- **Why:** Mechanical check for single Phases table on root

## Out of scope

- Separate plan file

## Goals and acceptance criteria

### G1 (fixture goal) — Exists for validate

- One goal so the folder is a valid Design.

## Users and context

- **Primary user:** Validate script
- **When:** Fixture run
- **Who may do this:** CI / agent verify

## User journeys

### Review Phases

Starting point: Validate runs on this folder.

1. They see Phases with Status.
2. They see no phase_status YAML.

End state: Exit 0.

Covers: G1 (fixture goal)
