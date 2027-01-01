# Create a medium or large spec

Writes the design and the main file. Read [running.md](../running.md) first, and [writing-style.md](../writing-style.md) before writing. For a small change use [small.md](small.md). For an epic, or a spec listed in one, start with [epic.md](epic.md).

## 1. Do the homework

1. Read all of the input: the message, every document it points at, the ticket ([repo-and-bootstrap.md](../repo-and-bootstrap.md) › Work items), or the item in `backlog.md`.
2. Read how the code does this today ([repo-and-bootstrap.md](../repo-and-bootstrap.md) › Read the repo). Reuse what [explore.md](explore.md) already found.
3. Sketch the technical approach for yourself, and try out what is uncertain ([running.md](../running.md) › Homework first).
4. If `spec_docs` has no `README.md`, do Bootstrap in the same file.
5. Settle for yourself, without asking: the size, the slug, feature or bug fix, and which `spec_docs`. State them in one line.

Before you go on, you should know who starts where, what they do, what they end with, what can go wrong, and which packages, accounts and commands the work needs.

## 2. Interview

Ask what [running.md](../running.md) › Interview lists, including how far to go without stopping. Typical questions that matter:

- what is in and what is out, when the request can be read in two ways
- which of two designs, when people would notice the difference. Describe each in a sentence, with your pick
- whether data is stored, and what happens to data that already exists
- everything you already know is on the **Always ask first** list

For a new or changed screen layout, you may add: "Want a wireframe? I suggest no." See [wireframe.md](wireframe.md).

## 3. Write

Create `spec_docs/<slug>/` with two files. Look at the [example](../examples/booking-reminders/) first.

- **`<slug>.design.md`** from [templates/design.md](../templates/design.md), or for a bug fix from [templates/design-bugfix.md](../templates/design-bugfix.md).
- **`<slug>.md`** from [templates/root.md](../templates/root.md): the header, the title block, **Source**, and **Decided for you** when it has something. Set `schema_version` to the number in [SCHEMA_VERSION](../SCHEMA_VERSION).

What the design needs:

- **Everything people will notice is decided,** or stands under **Needs your decision** with a suggested answer. Nothing is left to be discovered later.
- **Done when** holds every requirement, one result per line, with a label: `(G1)`. Exact limits, and empty, error and no-access states, go as points under it.
- **How it works** shows the order of events, with nothing that is not already a result. Leave it out when there are no steps.
- **Not included** names real things someone might expect.
- **Choices made** lists only choices with a real alternative.
- **No files or code types.** Those go in the technical spec.

Delete the item from `backlog.md` once its notes are under **Source**.

## 4. Check before the user sees it

1. Run the checker, `scripts/validate` in this skill's folder, on the folder. Fix every error, and every warning in text you wrote. If it cannot run, say so, and look by hand for leftover `{{…}}`, comments, and results without a label.
2. Look for contradictions between **Done when**, **How it works** and **Not included**.
3. Do the [outsider read](../design-quality.md#outsider-read) and fix what it finds.

## 5. Show the design

Show a short summary in chat, not the whole file: what changes and why, the results in one plain line each, what is not included, what you decided, any open question, and a link to the design. Name every item that needs a separate yes.

- **Step by step, or until ready to build:** wait for approval. On a correction, change the design. Carry on if the message also says go. Otherwise show what changed and ask again.
- **All the way:** do not wait and do not show it. The final message links to it.
- **The user asked only for a design:** stop here.

After approval, set `approved` to the date and carry on with [tech-specs.md](tech-specs.md).

## Linear

When the request came from a ticket, link the spec to it after writing: [linear-sync/link-document.md](linear-sync/link-document.md) › Link-back. If Linear is not available, say so once and carry on.
