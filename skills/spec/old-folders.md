# Older folders

Read this only when a folder does not match the current templates. Everything about retired names and shapes is here, and nowhere else. New work never uses them.

## What to do

- **Active folder from an older version.** Its `schema_version` is lower than [SCHEMA_VERSION](SCHEMA_VERSION), or missing. Offer `/spec update` once, with a suggested yes. You may continue without it: read the old names using the table below, and keep the folder's own names while you work in it.
- **Archived folder.** Leave it as it is. Never update, rename or report it.
- **Do not convert as a side effect.** Create, build and archive never rename old files or headings.

## Old and new names

| Old | Now |
| --- | --- |
| Tier (Low, Medium, High) | Difficulty |
| Close: `automated` | Needs you: `no` |
| Close: `human` | Needs you: `yes, after: …` |
| Awaiting sign-off | Waiting for you |
| `1 (needs sign-off)` under Depends on | `1 (after your OK)` |
| Combinable with | Can be done together with |
| Covers | Delivers |
| Acceptance scenarios, Done when, Gates | Checks, one list with the result beside each |
| Check: `automated` or `agent` | **How** names a command or what the agent looked at |
| Check: `human` | The phase's **Needs you** says `after: …` |
| Close-out: Verified | The **Result** of each check |
| Close-out: Deviations, Follow-ups, Blocked | Result: Changed from the plan, Left for later, Stopped because |
| Ran while awaiting | Work done while waiting for you |
| Pre-flight, Ask-before | Needs you: `yes, before: …` or `yes, ask me before: …` |
| Lands in | File |
| `Shared`, `SL1` | Used by several parts, `Part 1` |
| `Shared/R1`, `SL1/R1` | `R1`, `R2`, … in one sequence |
| Tier reason | Why this difficulty |
| Design deviations | Changes to the design |
| In the project settings: Verify tiers | Checks |
| In the project settings: Close → label map, `human` and `automated` | Needs you → label map, `yes` and `no` |

## Retired files

| File | What it was | Today |
| ---- | ----------- | ----- |
| `<slug>.gate.md` | Status | `<slug>.md` |
| `<slug>.spec.md` | Design | `<slug>.design.md` |
| `<slug>.plan.md` | Phases | `<slug>.md` |
| `<slug>.ui.md`, `<slug>.logic.md`, `<slug>.contracts.md`, `<slug>.data.md` | Separate technical documents | Sections in `<slug>.tech.md` |
| Names without the slug, such as `spec.md` or `tech.md` | Any of these | The same name with the slug |

The checker reports the first three, and names without the slug, as errors in an active folder. The separate technical documents stay readable. Convert them only when the user asks, and never keep them next to a `<slug>.tech.md`.

## Retired content

- **`tech: skipped`.** Once meant that no technical spec was needed. In an active folder, write the technical spec before building. Leave `progress` as it is when it is already `plan` or later. Do not write this value.
- **`phase_status`, Flow, Stages, Present?, Depth, and lite, standard or full.** Ignore them, and do not write them.
- **Code scope, Touched paths, Deliverables and Work split.** Not the list of files to change once a technical spec exists.
- **TL;DR, Proposed solution and Non-goals** in a design are now **Proposal** and **Out of scope**. An epic still has TL;DR and Non-goals.
- **Technical notes inside a design.** Read them as a technical spec.
- **`document_id` and `document_url`.** Ignore them.
- **Questions written as plain `Q1`** in a design or technical spec are now `QD1` and `QT1`.
