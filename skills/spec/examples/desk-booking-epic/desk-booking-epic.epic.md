---
work_item: n/a
tracker_spec_url: n/a
linear_project: n/a
linear_project_url: n/a
---

# Desk booking that people trust

**Kind:** epic

**What changes:** People can rely on a booked desk, and empty desks go back to others.
**Why:** People stopped booking, because desks were often taken or left empty.

## Source

> Notes from the office survey in January.

## Done when

- [ ] A booked desk is free for you when you arrive (G1).
- [ ] Fewer than one in twenty booked desks stays empty (G2).

## Not included

- Meeting rooms. They have their own system.

## Suggested specs

### S1 (double booking) — One desk can only be booked once

**Slug:** double-booking
**Depends on:** —
**Status:** done

- **What:** The second person sees that the desk was just booked.
- **Why:** It happened four times last month.
- **Includes:** the booking page and moving a booking.
- **Excludes:** cleaning up old bookings.

**Outcomes:**

- Two people can never hold the same desk on the same day.

### S2 (booking reminders) — People remember or cancel

**Slug:** booking-reminders
**Depends on:** S1 (double booking), mail wording
**Status:** done

- **What:** An email the day before, with a link to cancel.
- **Why:** One in five booked desks stays empty.
- **Includes:** the email, the cancel link and a switch to turn it off.
- **Excludes:** text messages.

**Outcomes:**

- People get one email the day before.
- People can cancel from that email.

## Tasks

### mail wording

Ask the office team to approve the text of the reminder.

**Depends on:** —
