# Folders, files and status

## Folders

Each spec is a folder: `spec_docs/<slug>/`. The slug is two to four words in kebab-case. The agent picks it.

- **More than one `spec_docs`.** A package may have its own. New folders go in the top-level one unless the user names another, or the change clearly belongs to one package that has its own. Say which in one line.
- **Identity is the full path.** When the user gives only a slug and several folders match, ask which one.
- **A slug is unique within its `spec_docs`**, including `archive/`. The same slug elsewhere is fine.
- **Epics end in `-epic`.** Other folders must not. An epic and its specs live in the same `spec_docs`.
- **An existing folder is resumed**, never recreated or wiped.

**File names.** These are the only files this skill creates in a spec folder:

| File | Name | Question it answers |
| ---- | ---- | ------------------- |
| Small page | `<slug>.md` with `size: small`, and no other document | Everything, on one page |
| Main file | `<slug>.md` | Where are we, and how did it go? |
| Design | `<slug>.design.md` | What will change, and why? |
| Technical spec | `<slug>.tech.md` | How will it be built? |
| Wireframe, optional | `<slug>.wire.html` | What could it look like? |
| Screenshots, optional | `images/…` | What did we see? |
| Epic | `<slug>.epic.md`, and no other document | Which specs are needed? |

Beside the folders, each `spec_docs` has a `README.md` with the project settings, a `backlog.md` and an `archive/`.

Files with other names, and headings that are not in the templates, come from older versions. Read [old-folders.md](old-folders.md) only when you meet one.

## Templates

`templates/` holds the starting shape of each file, and [examples/](examples/) a finished one. `{{…}}` is a blank to fill. HTML comments are notes for the writer: remove them. Leave out a section, a field or a table column that has nothing to say.

**Files to change have one home:** the **Files** lists in the technical spec, or the **Files** line on the small page.

## Status

`progress` at the top of `<slug>.md` only moves forward:

| `progress` | Meaning | `tech` |
| ---------- | ------- | ------ |
| `design` | The design or the small page is written | `pending` |
| `tech` | The technical spec is written | `emitted` |
| `plan` | The checks, and for large specs the phases, are written. Ready to build | `emitted` |
| `implementing` | Building has started | `emitted` |
| `archived` | Finished and moved to `archive/` | `emitted` |

A small page goes from `design` to `implementing` to `archived` and has no `tech` line. An epic has no status.

**The top of the main file** says the same in plain words: **Status**, **Needs you** and **Read more**. Update it whenever `progress` or a phase changes.

**Phase status** lives only in the **Phases** table: `Not started`, `Started`, `Reviewing`, `Waiting for you`, `Done`, `Deferred` or `Blocked`. A host's own to-do list is never a second place for it.

## Changing the design

**Until the build starts, the design can change.** Late ideas are still cheap then. Change it with the user, and bring the technical spec and the plan up to date in the same session.

**Once `progress` is `implementing`, it is fixed.** When the work shows that it is wrong:

- **Small difference.** People get the same result by another route. Add "Different from the design: …" under **Result** in the main file and carry on.
- **Real difference.** People would get something else. Ask, with a suggested answer. Then update the design and everything that depends on it.

A question that comes up after the design goes under **Needs your decision** in the main file.

## Feature or bug fix

`kind` is `feature` or `bugfix`. Choose it from the request and say so. The user's own word wins. A failing test alone does not make it a bug fix.

A bug fix has its own design template, with what happens now, what should happen and what must stay the same. One of its checks must fail without the fix and pass with it.

## Labels

Few things need a label. Use one only where something else refers to it.

| Label | What | Where it is defined |
| ----- | ---- | ------------------- |
| `(G1)` | A result | At the end of its line under **Done when** or **What should happen** |
| `Part 1 (name)` | A part of the technical spec | Its heading |
| `S1 (name)` | A suggested spec | Its heading in the epic |

Everywhere else, write a plain sentence and put the label in parentheses at the end. See [writing-style.md](writing-style.md). Never reuse a number.

## Backlog

`spec_docs/backlog.md` holds all work that has no spec yet: notes, ideas, chores and follow-ups. The user writes there in any form.

- **Add, but do not rewrite.** Put a new item in the section where it fits: a one-line task or idea, bigger work with its own heading, or a follow-up with a link to its spec. Leave the user's own notes as they are.
- **Creating a spec deletes its item,** after its notes are copied into **Source**.
- **Archiving moves open follow-ups there.** See [stages/archive.md](stages/archive.md).
- **Missing?** Create it from [templates/backlog.md](templates/backlog.md). When there is an `ideas.md` or `todos.md`, offer to rename that file instead, and keep its content. Never overwrite it.
