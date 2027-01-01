# Booking reminders — technical spec

What users get is in the [design](./plan-v4-status-fail.design.md).

## Used by several parts

### Rules

#### R1 (one per booking)

**File:** `package.json` › `reminders` (new, because nothing sends mail on a schedule yet)

- A booking gets at most one reminder.

## Part 1 (sending)

Finds the bookings for tomorrow and sends the mail. It ends when the mail is handed over.

### Rules

#### R2 (daily run)

**File:** `skills/spec/scripts/validate` › `validate`

- The run starts once a day.

## Part 2 (preference)

Stores the choice to switch reminders off.

### Rules

#### R3 (off means off)

**File:** `README.md` › `Spec`

- A person who switched it off gets nothing.
