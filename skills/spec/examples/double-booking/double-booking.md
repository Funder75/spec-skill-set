---
kind: bugfix
size: medium
epic: desk-booking-epic
depends_on: n/a
work_item: n/a
tracker_spec_url: n/a
run: until ready to build
approved: 2026-02-10
progress: archived
tech: emitted
schema_version: 4
---

# One desk, one booking

**Status:** finished
**Needs you:** no
**Read more:** [design](./double-booking.design.md), [technical spec](./double-booking.tech.md)

## Result

- **It works.** The second person sees that the desk was just booked, and picks another one.
- **Checked:** all 205 tests pass, including one that books a desk twice at the same moment.
- **Different from the design:** nothing.

## Decided for you

- The message shows free desks on the same floor first. Reason: most people book near their team.

## Checks

- [x] Of two bookings at the same moment, one is refused (G1, proves the fix). **Checked by:** test "same desk, same moment" in `bookings.test.ts`. It failed before the fix and passes now.
- [x] The second person sees the message and the free desks. **Checked by:** an agent, in the browser.
- [x] Moving your own booking still takes one step. **Checked by:** test "moves a booking" in `bookings.test.ts`.
- [x] The project's own checks pass. **Checked by:** `npm test` and `npm run lint`.

## Source

> "Two people had desk 14 again today." In the interview you said yes to changing the database, after a count showed no double bookings ahead.
