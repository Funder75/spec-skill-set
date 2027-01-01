# What comes next

Use this for "next", "continue" and "implement", and between the steps of a run.

**Find the folder.** Use the full path when you have it. Ask only when a slug matches several folders. Do not open `archive/` unless the user asks about a finished spec.

**Then take the first row that matches:**

| What you find | Next step |
| ------------- | --------- |
| No folder, and the user describes something to build | Pick the size ([running.md](running.md)), then create |
| No folder, and nothing to build from | Say there is no spec yet, name what is in `backlog.md`, and stop |
| `<slug>.epic.md` | See [Epics](#epics) |
| The folder is in `archive/` | Say it is finished. Change it only to correct the text |
| It was [built already](#built-already) | Offer to write the result and archive |
| `size: small` | [stages/small.md](stages/small.md), at the first step that is not done |
| Something under **Needs your decision** | Ask it |
| `progress: design`, and the design is not approved | Show the design summary and ask for approval |
| `progress: design`, and it is | [stages/tech-specs.md](stages/tech-specs.md) |
| `<slug>.tech.md` missing at any later status | [stages/tech-specs.md](stages/tech-specs.md) |
| `progress: tech` | [stages/plan.md](stages/plan.md) |
| `progress: plan` | [stages/plan.md](stages/plan.md) › Finish: show the plan, or start the build |
| `progress: implementing`, with work left | [stages/implement.md](stages/implement.md) |
| Everything done | [stages/archive.md](stages/archive.md) |

**Is the design approved?** Yes when `approved` at the top of the main file holds a date, or when `run` is `all the way`. A missing `run` means `step by step`.

**"Next" means do it.** Say in one line what the next step is, then start it. Stop only where [running.md](running.md) › How far to go says so. "Implement" or "build" is a yes to start building.

**A named step is done alone.** "Write the technical spec" runs that step and stops, unless the user also asked to carry on. When an earlier step is missing, do that first and say so.

## Built already

People sometimes build without updating the spec. When there is a technical spec and the work is not marked as started, look at its **Files** lists. Do the new files and functions exist, and do they do what the design says? Then say so, and offer to run the checks, write the result and archive. Do not build it again.

## Epics

An epic is a list of specs to create. It cannot be built, planned or archived itself.

When someone asks for the next step, or asks to build it, reply with a short overview and do not change the folder:

- each suggested spec: its name, slug, **Status** line, and what it covers
- each task, and which specs wait for it
- the suggested next one, as `/spec create spec for …`

Take the status only from the epic file. Say "not created yet" when a spec has no **Status** line. A task is done by hand or in a chat, and never gets a folder.
