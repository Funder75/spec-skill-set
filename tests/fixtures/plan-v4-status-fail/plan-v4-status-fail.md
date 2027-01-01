---
kind: feature
epic: n/a
depends_on: n/a
work_item: n/a
tracker_spec_url: n/a
progress: implementing
tech: emitted
schema_version: 4
---

# Booking reminders

- **Design:** [plan-v4-status-fail.design.md](./plan-v4-status-fail.design.md)
- **Technical spec:** [plan-v4-status-fail.tech.md](./plan-v4-status-fail.tech.md)
- **Approved:** 2026-12-01

## Source

> A request in chat.

## Assumptions

- Reminders go out at nine in the morning.

## Phases

| Phase | Name | Status | Difficulty | Needs you | Depends on | Can be done together with |
| ----- | ---- | ------ | ---------- | --------- | ---------- | ------------------------- |
| 1 | Send the reminder | Waiting for you | Hard | maybe | — | — |
| 2 | Switch it off | Started | Low | yes, before: the sender address | 1 (after your OK), 7 | — |

## Phase 1 — Send the reminder

**Goal:** People get the mail the day before.

**Delivers:** G1 (day before), Part 1 (sending)

**Read first:**

- [plan-v4-status-fail.tech.md › Part 1 (sending)](./plan-v4-status-fail.tech.md#part-1-sending)

**Not in this phase:** Switching it off.

### Checks

- [x] **A1.1 Mail the day before**
  - When a booking is tomorrow, one mail goes out today.
  - How: `npm test -- reminders`
  - Result: 

### Result

- Changed from the plan: None of the files moved.

## Phase 2 — Switch it off

**Goal:** People can switch the mail off.

**Delivers:** G2 (opt out), Part 2 (preference)

**Read first:**

- [plan-v4-status-fail.tech.md › Part 2 (preference)](./plan-v4-status-fail.tech.md#part-2-preference)

**Not in this phase:** Other kinds of mail.

### Checks

- [x] **A2.1 No mail after switching off**
  - Given the choice is off, when the daily run starts, no mail goes out.
  - How: `npm test -- preference`
  - Result: Passed.
- [ ] **A2.2 The text reads well**
  - The user reads the mail once.
  - How: open the sample in `tests/sample.html`
  - Result:

### Result

- Work done while waiting for you:
