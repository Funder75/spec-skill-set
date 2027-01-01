# Booking reminders

## Proposal

- **What:** People get a reminder the day before a booking.
- **Why:** Many forget, and the desk stays empty.

## Out of scope

- Reminders by text message.

## Goals and acceptance criteria

### G1 (day before) — A reminder goes out the day before

- A person with a booking tomorrow gets one email today.

### G2 (opt out) — People can switch reminders off

- After switching it off, no more reminders arrive.

## User journeys

### Get a reminder

Starting point: a person has a booking tomorrow.

1. They get an email with the time and the desk.
2. They open the link to change or cancel.

End state: they have read the reminder.

Goes wrong when:

- The booking is cancelled before the email goes out. Then no email is sent.

Delivers: G1 (day before), G2 (opt out)
