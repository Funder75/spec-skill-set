---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: plan
phase_status:
  "1": Not started
  "2": Not started
---

# Design proposal lead — gate

## Source

> Originated from chat planning for the stakeholder Design template reorder, then revised after `/spec audit` to fold in Out of scope placement, opened-modules cleanup, designer experience blocks, child-spec gate alignment, and forward-only stage rules (deferring old-folder migration to a future `/spec update` command).

## Flow

Stakeholder glance of folder progress. Checkboxes mirror Progress; Progress stays canonical. See this tree’s `README.md` for the lifecycle sequence diagram.

- [x] **Design** — Scope accepted; Design stays the human baseline.
⬇︎ _human gate_
- [x] **Tech docs** — Technical docs and Present? settled.
⬇︎ _human gate_
- [ ] **Plan** — Implementation plan written _(current)_.
⬇︎ _ai or human gate_
- [ ] **Implementing** — Phases in progress.
⬇︎ _human gate_
- [ ] **Archive** — Folder moved when work is finished.

## Present?

| Doc | Present? | Reason |
| --- | -------- | ------ |
| logic | yes | Four emit rules across create, tech, plan, implement, audit, and Linear Abstract ([design-proposal-lead.logic.md](./design-proposal-lead.logic.md)) |
| contracts | not needed | No new types, APIs, or storage beyond markdown templates |
| ui | not needed | No user-facing product UI |
| plan | yes | Two-phase implementation packets ([design-proposal-lead.plan.md](./design-proposal-lead.plan.md)) |

## Phases

| Phase | Name | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ---- | ----- | ---------- | --------------- | ------------- |
| **1** | Proposal-led Design emit | Medium | automated | — | — | n/a |
| **2** | Gate Code scope and stages | High | automated | 1 | — | n/a |
