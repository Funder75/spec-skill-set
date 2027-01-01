# Booking reminders: technical spec

What people get is in the [design](./check-paths-v4-fail.design.md).

## Approach

A daily job collects tomorrow's bookings, groups them by person, and sends one email each. It uses the mail queue that already sends the booking confirmations. The setting is a new column on the profile, and the job reads it. The cancel link opens the existing booking page, which gets a Cancel button for the owner.

## Part 1 (daily email)

Finds the bookings and sends the emails. It does not change a booking.

**Files:**

- `skills/spec/scripts/validate` › `registerJobs`: start the new job at 9:00 on working days
- `src/jobs/sendReminders.ts` (new, because each job has its own file): the job
- `src/mail/templates/reminder.ts` (new, because each email has its own template): the text
- `tests/missing.sh` › `profiles`: new column for the setting
- `README.md` › `NotificationSettings`: new switch

**Copy this pattern:** `CONTRIBUTING.md` › `sendInvoices`. Use the same way to avoid sending twice after a restart.

- On Friday the job sends the reminders for Monday.
- It skips people who turned reminders off, and bookings made after 9:00.
- It sends at most one email per person per day, also when the job runs twice.

### Profile setting

| Field | Type | Rule |
| ----- | ---- | ---- |
| `remindersEnabled` | boolean | Required, `true` for existing and new people |

## Part 2 (cancel from the email)

Lets the owner cancel on the booking page. It sends no email.

**Files:**

- `src/jobs/sendReminders.ts` › `BookingPage`: Cancel button and the "already cancelled" text
- `README.md` › `cancelBooking`: refuse anyone but the owner

**Also update these callers:** `tests/missing-caller.sh` › `cancelSelected`

- Opening the link never changes the booking. Only the button does.
- An administrator can still cancel any booking from the list.

### Errors

| When | What happens |
| ---- | ------------ |
| Already cancelled | The page says "This booking is already cancelled" |
| Not signed in | Sign in first, then back to the booking |
| Not your booking | "You can only cancel your own bookings" |

## Risks

- **Emails sent twice.** The job marks a booking as reminded in the same step as it queues the email.
- **New column on a live table.** It has a default value, so the change does not block bookings.
