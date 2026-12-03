# Scoped id fail

## Proposal

- **What:** Expected-fail fixture for bare compound cites and conflicting short names
- **Why:** Prove validate flags ScopedRuleId defects and bare `tech.md`

## Out of scope

- Passing validate

## Goals and acceptance criteria

### G1 (fixture goal) — Exists for validate

- One goal so Design parses. Same-line leniency is per identity: see SL1/R1 and also G1 (fixture goal) on this line so bare `SL1/R1` is not excused by the unrelated full form.

Conflicting short names for the same compound identity: SL1/R2 (alpha name) versus SL1/R2 (beta name).

Flat rule must stay bare beside a full compound: Compare R1 and SL1/R1 (local rule).

Shorter slice must stay bare beside a longer full form: Compare SL1 with SL11 (other slice).

Unclosed short name stays bare: Use SL3/R1 (local rule

## Users and context

- **Primary user:** Validate script
- **When:** Expected-fail fixture run
- **Who may do this:** CI / agent verify

## User journeys

### Expect validate failure

Starting point: Validate runs on this folder.

1. They see bare-citation and reused-id findings.
2. They see bare basename `tech.md`.

End state: Exit non-zero with those finding classes.
