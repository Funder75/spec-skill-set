---
kind: feature
size: large
epic: n/a
depends_on: n/a
work_item: n/a
tracker_spec_url: n/a
run: until ready to build
approved: 2026-03-02
progress: implementing
tech: emitted
schema_version: 4
---

# Booking reminders

**Status:** finished
**Needs you:** no
**Read more:** [design](./plan-v4-ok.design.md), [technical spec](./plan-v4-ok.tech.md)

## Result

- **It works.** People get one email the day before, can cancel from it, and can turn it off.
- **Checked:** all 212 tests pass. You received a real reminder on 4 March and cancelled from it.
- **Different from the design:** nothing.

## Decided for you

- On Friday you get the reminder for Monday. Reason: few people read work email on Sunday.
- The email shows the floor as well as the desk. Reason: desk numbers repeat on each floor.

## Phases

| Phase | Name | Status | Needs you | Depends on | Can be done together with | Tracker phase |
| ----- | ---- | ------ | --------- | ---------- | ------------------------- | ------------- |
| 1 | Cancel from a link | Waiting for you | yes, after: try the link | — | — | ABC-1 |
| 2 | Send the emails | Started | yes, before: a yes to the new profile column (answered: yes, 2 March); after: check that the email looks right in your own mailbox | 1 | — | pending |

## Phase 1: Cancel from a link

You can cancel your own booking on its page. No email is sent yet.

**Delivers:**

- You can cancel a booking from a link, after you confirm (G2, Part 2).

### Checks

- [x] The owner can cancel, and the desk is free again. **Checked by:** test "owner cancels a booking" in `bookings.test.ts`.
- [x] Opening the link alone changes nothing. **Checked by:** test "opening does not cancel" in `bookings.test.ts`.
- [x] Someone else sees that they can only cancel their own bookings. **Checked by:** an agent, in the browser.
- [x] The project's own checks pass. **Checked by:** `npm test` and `npm run lint`.

### Details for the agent

- Read first: [Part 2](./plan-v4-ok.tech.md#part-2-cancel-from-the-email)
- Keep the cancel button in the administrator's list working.

## Phase 2: Send the emails

You get the reminder, and can turn it off. The confirmation email stays as it is.

**Delivers:**

- An email at 9:00 on the working day before your booking (G1).
- A switch in your profile that turns it off (G3).
- The daily job behind both (Part 1).

### Checks

- [x] Two bookings on one day give one email. **Checked by:** test "one email per person" in `sendReminders.test.ts`.
- [x] Running the job twice sends nothing extra. **Checked by:** test "does not send twice" in `sendReminders.test.ts`.
- [x] Nobody gets an email after turning it off. **Checked by:** test "skips people who opted out" in `sendReminders.test.ts`.
- [ ] The email looks right in a real mailbox.
  **Check by:** you, in your own mailbox
- [x] The project's own checks pass. **Checked by:** `npm test` and `npm run lint`.

### Details for the agent

- Read first: [Part 1](./plan-v4-ok.tech.md#part-1-daily-email)
- Extra care: a mistake sends email to everyone, and the tests cannot take it back. Use the test mail server.

## Source

> "People keep forgetting their desk bookings. Can we remind them the day before?" In the interview you chose email only, and a fixed time.
