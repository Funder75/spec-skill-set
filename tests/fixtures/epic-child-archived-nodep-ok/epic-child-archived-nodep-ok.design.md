# Epic child archived nodep ok

## Proposal

- **What:** Epic-child link fixture
- **Why:** Cover fixture-epic-archived-nodep child Depends on agreement

Quiet Design for epic-child fixture.

## Out of scope

- Production skill edits

## Goals and acceptance criteria

### G1 (fixture goal) — Epic child links validate

- One goal so the folder is a valid lean Design.

## Users and context

- **Primary user:** Validate script
- **When:** Fixture run
- **Who may do this:** CI / agent verify

## User journeys

### Check epic child links

Starting point: A child folder points at an epic.

1. Validate resolves the epic and compares Depends on.
2. Exit 0 when they agree.

End state: Link check passes.

Goes wrong when:

- Suggested specs omit the child or Depends on disagrees

Covers: G1 (fixture goal)
