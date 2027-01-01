---
kind: {{feature | bugfix}}
epic: {{epic slug, or "n/a"}}
depends_on: {{slugs or tasks from the epic, separated by ", ", or "n/a"}}
work_item: {{id, or "n/a"}}
tracker_spec_url: n/a
progress: design
tech: pending
schema_version: {{number from SCHEMA_VERSION}}
---
<!-- The main file: where the work stands. Remove every comment.
     When the spec is created, write only down to Assumptions. The rest is added when the work is planned. -->

# {{Title}}

- **Design:** [{{slug}}.design.md](./{{slug}}.design.md)
- **Technical spec:** n/a
<!-- After approval, add:  - **Approved:** {{YYYY-MM-DD}}
     After the technical spec is written, replace n/a with a link to ./{{slug}}.tech.md. -->

## Source

<!-- Where the request came from: a short note, a document, or a ticket title with a short description. Not the whole ticket. -->

> {{…}}

## Assumptions

<!-- What was decided without asking. One plain sentence each. Add to it at any time. Leave the section out when there are none. -->

- {{…}}

<!-- ========== Added when the work is planned (stages/plan.md) ========== -->

## Phases

<!-- One table. Status lives only here. New rows start at Not started.
     With one phase, leave out "Depends on" and "Can be done together with".
     Without a linked ticket, leave out "Tracker phase".
     Needs you is one of:
       no
       yes, before: {{what you need from the user before this phase starts}}
       yes, ask me before: {{the risky action}}
       yes, after: {{what only the user can judge, and why}}
     Join several with "; ". Write the answer next to a "before" item: (answered: …).
     Depends on is — or phase numbers. "1 (after your OK)" waits for the user's OK on phase 1. -->

| Phase | Name | Status | Difficulty | Needs you | Depends on | Can be done together with | Tracker phase |
| ----- | ---- | ------ | ---------- | --------- | ---------- | ------------------------- | ------------- |
| 1 | {{name}} | Not started | {{Low / Medium / High}} | {{no}} | — | — | n/a |

## Phase {{n}} — {{name}}

<!-- Repeat for each phase. Do not repeat the table's values here. -->

**Goal:** {{what exists when this phase is finished}}

**Delivers:** {{G1 (short name), Part 1 (short name)}}

**Read first:**

- [{{slug}}.tech.md › Part 1 (short name)](./{{slug}}.tech.md#part-1-short-name)

**Not in this phase:** {{nearby work to leave alone}}

**Why this difficulty:** {{the one thing that decides it}}

<!-- Optional. Only when the order of work, or a hidden connection between files, is not clear from the technical spec. -->
**Suggested order:** {{…}}

### Checks

<!-- One list. Each check is written once, with its result beside it.
     Start with what a user can see. Add one line for the project's own checks (tests, lint, build).
     For a bug fix, add "(proves the fix)" to the title of the check that fails without the fix.
     How: a command, a test name, or what to look at. Code that runs needs a real test. -->

- [ ] **A{{n}}.1 {{short title}}**
  - {{When …, then …. Add "Given …" when the starting point matters.}}
  - How: {{test, command, or what to look at}}
  - Result:

### Result

<!-- Filled in during the work. Write only the lines that have something to say. Keep the last line, empty, until it is used. -->

- Changed from the plan:
- Left for later:
- Stopped because:
- Work done while waiting for you:

<!-- ========== Added only when needed ========== -->

## Changes to the design

<!-- When the work ended up different from the approved design. -->

- **{{YYYY-MM-DD}}, {{what changed}}.** {{Why, and which goal it touches.}}

## Open questions

<!-- Product questions that came up after approval. -->

### Q1 ({{short name}}) — {{question}}

- **Stops:** {{phase number, or nothing}} · **Suggested answer:** {{…}}

## As built

<!-- Added when the spec is finished: where things ended up, and any gap. -->

- {{…}}
