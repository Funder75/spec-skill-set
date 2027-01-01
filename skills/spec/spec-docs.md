# Folders, files and status

## Folders

Each spec is a folder: `spec_docs/<slug>/`. The slug is two to four words in kebab-case. The agent picks it.

- **More than one `spec_docs`.** A package may have its own. New folders go in the top-level one unless the user names another, or the change clearly belongs to one package that has its own. Say which in one line.
- **Identity is the full path.** When the user gives only a slug and several folders match, ask which one.
- **A slug is unique within its `spec_docs`**, including `archive/`. The same slug elsewhere is fine.
- **Epics end in `-epic`.** Other folders must not. An epic and its specs live in the same `spec_docs`.
- **An existing folder is resumed**, never recreated or wiped.

**File names.** These are the only files this skill creates in a spec folder:

| File | Name | Written by |
| ---- | ---- | ---------- |
| Small page | `<slug>.md` with `size: small`, and no other file | [stages/small.md](stages/small.md) |
| Main file | `<slug>.md`: status, source, assumptions, then the plan and its results | [stages/create-spec.md](stages/create-spec.md), [stages/plan.md](stages/plan.md), [stages/implement.md](stages/implement.md) |
| Design | `<slug>.design.md` | [stages/create-spec.md](stages/create-spec.md) |
| Technical spec | `<slug>.tech.md` | [stages/tech-specs.md](stages/tech-specs.md) |
| Wireframe, optional | `<slug>.wire.html` | [stages/wireframe.md](stages/wireframe.md) |
| Epic | `<slug>.epic.md`, and no other file | [stages/epic.md](stages/epic.md) |

Files with other names, and headings that are not in the templates, come from older versions. Read [old-folders.md](old-folders.md) only when you meet one.

## Templates

`templates/` holds the starting shape of each file. `{{…}}` is a blank to fill. HTML comments are notes for the writer: remove them. Leave out a section the feature does not need. Remove every `[SUGGESTION: …]` marker once the user has accepted the text.

**Files to change have one home:** the **File** lines in the technical spec, or on the small page. Nothing else lists them a second time.

## Status

The status of the folder is `progress` at the top of `<slug>.md`. It only moves forward:

| `progress` | Meaning | `tech` |
| ---------- | ------- | ------ |
| `design` | The design or the small page is written | `pending` |
| `tech` | The technical spec is written | `emitted` |
| `plan` | The phases are written | `emitted` |
| `implementing` | Building has started | `emitted` |
| `archived` | Finished and moved to `archive/` | `emitted` |

A small page goes from `design` to `implementing` to `archived` and has no `tech` line. An epic has no status line.

**Phase status** lives only in the **Phases** table of the main file: `Not started`, `Started`, `Reviewing`, `Waiting for you`, `Done`, `Deferred` or `Blocked`. A host's own to-do list is never a second place for it.

**The design is fixed after approval.** Once `progress` is past `design`, do not quietly edit what users get. When the work shows that the design is wrong:

- **Small difference.** Users get the same result by another route. Record it under **Changes to the design** in the main file and carry on.
- **Real difference.** Users would get something else. Ask, with a suggested answer. Then update the design and every document that depends on it in the same session. `progress` stays where it is.

New product questions after approval go in the main file, and new technical ones in the technical spec.

## Feature or bug fix

`kind` at the top of the main file is `feature` or `bugfix`. Choose it from the request and say so. The user's own word wins. A failing test alone does not make it a bug fix. A missing `kind` means `feature`.

A bug fix describes behaviour before and after instead of user journeys. One of its checks must fail without the fix and pass with it.

## Numbers

| Letter | What | Where |
| ------ | ---- | ----- |
| `G` | Goal | Design, epic |
| `D` | Decision | Design |
| `QD`, `QT`, `Q` | Open question | Design, technical spec, main file |
| `R` | Technical rule, one sequence for the whole file | Technical spec |
| `S` | Suggested spec | Epic |
| `A1.2` | Second check of phase 1 | Main file |

Every letter except `A` takes a short name: `R4 (order lock)`. See [writing-style.md](writing-style.md) › Numbers and names.

**Parts.** A technical spec that covers several concerns is split into `Part 1 (checkout)`, `Part 2 (emails)` and so on, plus **Used by several parts**.
