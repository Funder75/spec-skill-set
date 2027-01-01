# Linear sync

The repo is the original. Linear shows a copy: an issue for the spec, a sub-issue for each phase, and their status. Nothing is ever copied from Linear back into a document.

This file covers the shared rules and the sync that the user asks for. During a run, a stage reads [Before writing](#before-writing-to-linear) here and then only the one file it names:

| File | What it does | Used by |
| ---- | ------------ | ------- |
| [linear-sync/link-document.md](linear-sync/link-document.md) | Links the issue to the folder, and writes its description | create, epic, this sync |
| [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md) | Creates, updates and closes sub-issues | plan, implement, this sync |
| [linear-sync/status.md](linear-sync/status.md) | Mirrors status | every stage that changes status |

## What is stored where

| Value | Place |
| ----- | ----- |
| Issue and its address | `work_item` and `tracker_spec_url`, at the top of `<slug>.md`, or of `<slug>.epic.md` for an epic |
| Linear project, epics only | `linear_project` and `linear_project_url`, at the top of `<slug>.epic.md` |
| Sub-issue of a phase | The **Tracker phase** column of the phases table. Add the column when it is needed |

Each holds a real id, `n/a`, or `pending`. `pending` means that a create call was started and its result is not known yet. An epic has an issue or a project, never both.

## Before writing to Linear

1. **The tools work.** If Linear's tools are missing or refuse access, say so once, skip the write, and carry on. A spec never fails because of Linear.
2. **The settings are there.** Read **Work items** in the [project settings](../conventions.md). If a field this write needs is missing, skip the write and say which field. Never make up a team, project, status or label.
3. **There is an id.** During a run, write only to ids stored in the repo. On `n/a`, do nothing. On `pending`, do nothing and mention it once.
4. **Never search by title** to guess which issue belongs to a spec or a phase.
5. **Leave other people's work alone.** Change only issues whose id is stored in this folder.
6. **No secrets,** only their names.

**Creating something.** Write `pending` in the repo first and save. Then create it in Linear, and replace `pending` with the returned id at once.

**Repairing `pending`.** Ask the user first. Then one narrow look is allowed: for a phase, the sub-issues of this spec's issue. For a spec or an epic, the issues or projects of the configured team with a comment that names this folder's path. Found: store its id. Not found: create it.

**An id that Linear does not know.** Ask whether to create a new one or to correct the id.

## Sync on request

For `/spec linear sync`. It creates what is missing, repairs what is broken, and updates the rest. During a normal run, never do this as a side effect.

### 1. Ask once

Ask these in one message, with suggested answers. Do not store the answers: ask again at the next sync.

- **For an epic with no link yet:** should it become a Linear project or an issue?
- **What should the description in Linear say?**
  - **Short (suggested):** title, what and why
  - **Full:** the whole design, epic or small page
  - **Custom:** text the user gives
  - **Leave it:** change no description, and post no link comment
- Any missing setting: team, project, status names.

If an epic has both a real issue and a real project, ask which one to keep, and set the other to `n/a`. Do not delete anything in Linear.

### 2. Spec or epic

- **No id:** create the issue, or for an epic the project, with the title and the chosen description. Store the id and address.
- **Real id:** update the title, the status and the chosen description where they differ. An epic has no status to mirror.
- **Link comment:** post it when the address is still `n/a`, unless the user chose **Leave it**. See [linear-sync/link-document.md](linear-sync/link-document.md).

An epic is finished here. Do not create issues for the specs it lists. Each one gets its own when it is synced.

**A spec that belongs to an epic.** Read the epic in the same `spec_docs`, by its stored slug:

| The epic has | The spec's issue |
| ------------ | ---------------- |
| An issue | becomes a sub-issue of it |
| A project | goes into that project |
| Neither, or `pending` | stands alone. Say that the epic is not linked yet |
| No file | stands alone. Say that the epic is missing |

Correct this on later syncs when it differs.

### 3. Phases

Only when the main file has phases. A small page has none.

1. Create missing sub-issues and update the rest: [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md).
2. Compare each sub-issue's status with the phases table, and correct it: [linear-sync/status.md](linear-sync/status.md).
3. At the end, once: [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md) › What waits for what.

Post a progress comment only when a status really changed. Then tell the user what was created, updated and skipped.
