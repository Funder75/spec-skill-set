# Older folders

Read this only when a folder does not match the current templates. Everything about retired names and shapes is here, and nowhere else. New work never uses them.

## What to do

- **Active folder from an older version.** Its `schema_version` is lower than [SCHEMA_VERSION](SCHEMA_VERSION), or missing. Offer `/spec update` once, with a suggested yes. You may continue without it: read the old names using the table below, and keep the folder's own names while you work in it.
- **Archived folder.** Leave it as it is. Never update, rename or report it.
- **Do not convert as a side effect.** Create, build and archive never rename old files or headings.

## Old and new names

| Old | Now |
| --- | --- |
| Proposal, TL;DR, Problem | What changes, Why |
| Goals and acceptance criteria | Done when. In a bug fix, What should happen |
| `G3 (short name)` in a sentence | A plain sentence, with `(G3)` at the end |
| User journeys, Experience and states, Users and context | How it works |
| Out of scope, Non-goals | Not included |
| Open questions, and `QD1`, `QT1`, `Q1` | Needs your decision, without numbers |
| Decisions, and `D1` | Choices made, without numbers |
| Constraints, Concerns, Notes, Glossary | Worth knowing, or explained where the word is used |
| Current, Expected and Unchanged behaviour | What happens now, What should happen, What must stay the same |
| Lands in | Files, one list per part |
| `Shared`, `SL1` | Used by several parts, `Part 1` |
| `Shared/R1`, `SL1/R1` | Plain bullets, without numbers |
| Tier (Low, Medium, High), Tier reason | Extra care, only for a phase that needs it |
| Close: `automated` or `human` | Needs you: `no`, or `yes, after: …` |
| Pre-flight, Ask-before | Needs you: `yes, before: …`, or `yes, ask me before: …` |
| Awaiting sign-off | Waiting for you |
| `1 (needs sign-off)` under Depends on | `1 (after your OK)` |
| Combinable with | Can be done together with |
| Covers | Delivers |
| Test plan, Acceptance scenarios, Done when, Gates, and Close-out: Verified | Checks, one list. Each line ends with **Checked by:** |
| Approach in a phase | Details for the agent |
| Close-out: Follow-ups | Follow-ups, and after archiving `backlog.md` |
| Close-out: Blocked | Stopped because |
| Ran while awaiting | Built while waiting for your OK |
| Design deviations, As built | Result |
| In the project settings: Verify tiers | Checks, with the rows All and Extra care |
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
- **Epics** from before version 4 may keep TL;DR, Goals and acceptance criteria, and Non-goals.
- **Technical notes inside a design.** Read them as a technical spec.
- **`document_id` and `document_url`.** Ignore them.
