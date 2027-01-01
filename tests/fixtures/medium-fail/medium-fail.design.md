# One desk, one booking

**What changes:** Two people can no longer book the same desk for the same day.
**Why:** It happened four times last month, and someone had to go home each time.

## Needs your decision

- **Also for rooms?** I suggest no.

## What happens now

- When two people book the same desk within about a second, both see "Booked".

## What should happen

- [x] The first person gets the desk. The second one sees "Someone just booked this desk" and the desks that are still free (G1).

## What must stay the same

- You can still move your own booking to another desk in one step.
- Booking a free desk is as fast as today.

## The cause

The page checks whether the desk is free, and saves the booking a moment later. Two people can both pass the check before either is saved.

## How we check it

A test books the same desk twice at the same moment. Today both succeed. After the fix, one of them is refused.

See [the map](./map.md).

## Not included

- Cleaning up the double bookings that already exist. There are none for the coming weeks.
