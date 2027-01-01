# Epics

An epic is one file that lists several specs to create, and tasks that need no spec. It is never built itself. Read [running.md](../running.md) for questions and approval.

## Create an epic

Only when the user says "create epic".

1. Read the input and the code it depends on. Then ask the questions that matter, with suggested answers. Usually that is what is in and out, and how the work is split.
2. Show the proposed list in chat: each suggested spec in a line or two, the order, and the tasks. Get one approval.
3. Write `spec_docs/<slug>/<slug>.epic.md` from [templates/epic.md](../templates/epic.md), and no other file. Look at the [example](../examples/desk-booking-epic/desk-booking-epic.epic.md). The slug ends in `-epic` and has two to four words including that. Do not add a status line, a technical spec or a plan.
4. Run the checker on the folder and fix what it finds. Do the [outsider read](../design-quality.md#outsider-read).
5. When the input was a ticket, put its number in `work_item` and link back: [linear-sync/link-document.md](linear-sync/link-document.md) › Link-back. Do not copy the ticket's criteria into the epic, and never copy text from Linear back into the epic.

Stop there. Say that the next step is `/spec create spec for` one of the listed specs.

**How much to write per suggested spec.** Enough to start the spec without a new interview: what, why, what is in, what is out, and the outcomes. No journeys, no plan.

## Create a spec from an epic

For "`/spec create spec for` …" with an epic file or folder. Check these in order. Each stop changes nothing.

1. **Which one.** The user names a suggested spec by number or slug. With no name, suggest the first one that is ready, as part of the questions.
2. **Is it a task?** Say that a task is done by hand or in a chat, and stop.
3. **Is it listed?** When it is not, say so. Offer to add it to the epic or to create a separate spec. Add it only when the user says so.
4. **Is the slug free?** When a folder with that slug already exists here or in `archive/`, say so and stop.
5. **Is it waiting for a task?** Name the task and ask whether it is done. Other specs it depends on do not stop this step.

Then create the spec as usual. Pick the size from [running.md](../running.md). A suggested spec can have any size. These things differ:

- It goes in the same `spec_docs` as the epic, under the slug from the list. It cannot go elsewhere.
- What, why, in and out come from the list. Do not ask about them again.
- Each outcome becomes a line under **Done when**. Name the epic under **Source**.
- In the main file, `epic` is the epic's slug. `depends_on` is the list's **Depends on**, with each spec written as its slug. Use `n/a` when there is none.
- In the epic, set `**Status:** created` for that one spec and change nothing else.

## Add to an epic

Only when the user asks to add to or expand it. A new spec on a related subject is not a reason. Give the new entry the next free number and never reuse one. An ordinary new spec never touches an epic.

## When a spec is finished

[archive.md](archive.md) sets `**Status:** done` in the epic, in the same `spec_docs`. If the epic or the entry is missing, mention it and carry on.
