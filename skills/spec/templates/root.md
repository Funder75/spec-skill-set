---
kind: {{feature | bugfix}}
size: {{medium | large}}
epic: {{epic slug, or "n/a"}}
depends_on: {{slugs or tasks from the epic, separated by ", ", or "n/a"}}
work_item: {{id, or "n/a"}}
tracker_spec_url: n/a
run: {{step by step | until ready to build | all the way}}
approved: {{no, or the date the design was approved}}
progress: design
tech: pending
schema_version: {{number from SCHEMA_VERSION}}
---
<!-- Main file: where are we, and how did it go? Remove every comment.
     When the spec is created, write only the title block, Source, and Decided for you when it has something.
     A finished example: examples/booking-reminders/booking-reminders.md -->

# {{Title}}

**Status:** {{waiting for your OK on the design | writing the plan | building phase 2 of 3 | finished}}
**Needs you:** {{no | yes, and what for}}
**Read more:** [design](./{{slug}}.design.md)

## Needs your decision
<!-- Only while something is open. A question that came up after the design. -->

- **{{Question?}}** I suggest {{answer}}, because {{reason}}.

## Result
<!-- Filled in when finished: what was delivered, and what differs from the design.
     Add a difference as soon as it happens, as "- **Different from the design:** …". -->

- {{…}}

## Decided for you
<!-- What the agent settled without asking. -->

- {{The choice}}. Reason: {{…}}.

## Phases
<!-- Large only. Medium has no phases: write one "## Checks" and, when needed, "## Details for the agent" here instead.
     Number the phases in the order they are built. Status lives only in this table.
     Add a column only when it is used: "Depends on", "Can be done together with", "Tracker phase".
     Without "Depends on", each phase builds on the ones above it.
     Needs you: no, or yes followed by one or more of these, separated by ";":
       before: {{what you need first}} (answered: …)
       ask me before: {{the risky action}} (answered: …)
       after: {{what only the user can judge, and why}} -->

| Phase | Name | Status | Needs you |
| ----- | ---- | ------ | --------- |
| 1 | {{name}} | Not started | no |

## Phase 1: {{name}}

{{What exists when this phase is done, and what it leaves alone.}}

**Delivers:**

- {{One plain sentence}} (G1).

### Checks
<!-- One line per check. When it has run, tick it and change "Check by" to "Checked by", with the result.
     A bug fix marks the check that fails without the fix with "(proves the fix)". -->

- [ ] {{What is true when it works}}. **Check by:** {{a test, a command, or what to look at}}

### Details for the agent
<!-- Tests to write, build order, links into the technical spec, and "Extra care: why" for a risky phase. -->

- Read first: [Part 1](./{{slug}}.tech.md#part-1-short-name)
- Tests to write: {{…}}

## Follow-ups
<!-- Only while there are some. Archiving moves each one to backlog.md, or drops it with a reason. -->

- {{…}}

## Source

> {{Where the request came from, in short, and what the user answered in the interview.}}
