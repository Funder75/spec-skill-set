# One desk, one booking: technical spec

What people get is in the [design](./double-booking.design.md).

## Approach

The database refuses a second booking for the same desk and day. The booking code turns that refusal into a clear message. The check that exists today stays, because it gives a faster answer in the normal case.

**Files:**

- `src/bookings/schema.ts` › `bookings`: unique index on desk and day, for bookings that are not cancelled
- `src/bookings/api.ts` › `createBooking`: turn the refusal into the "just booked" answer
- `src/bookings/BookingForm.tsx` › `BookingForm`: show the message and the free desks

**Also update these callers:** `src/bookings/api.ts` › `moveBooking`

- Moving a booking removes the old one and adds the new one in one transaction.
- A cancelled booking never blocks a new one.

## Risks

- **Existing double bookings.** The index cannot be added while there are any. Count them first, and stop when the number is not zero.
