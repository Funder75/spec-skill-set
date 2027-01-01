# What comes next

Use this for "next", "continue" and "implement", and between the steps of a run.

**Find the folder.** Use the full path when you have it. Ask only when a slug matches several folders. Do not open `archive/` unless the user asks about a finished spec.

**Then take the first row that matches:**

| What you find | Next step |
| ------------- | --------- |
| No folder, and the user describes something to build | Pick the size ([running.md](running.md)), then create |
| No folder, and nothing to build from | Say there is no spec yet, and stop |
| `<slug>.epic.md` | See [Epics](#epics) |
| The folder is in `archive/` | Say it is finished. Change it only to correct the text |
| `size: small` | [stages/small.md](stages/small.md), at the first step that is not done |
| An open question that [matters](running.md#questions) and has no answer | Ask it, together with any others |
| `progress: design`, design not approved | Show the design summary and ask for approval |
| `progress: design`, design approved | [stages/tech-specs.md](stages/tech-specs.md) |
| `<slug>.tech.md` missing at any later status | [stages/tech-specs.md](stages/tech-specs.md) |
| `progress: tech` | [stages/plan.md](stages/plan.md) |
| A phase that is not `Done` or `Deferred` | [stages/implement.md](stages/implement.md) |
| Every phase `Done` or `Deferred` | [stages/archive.md](stages/archive.md) |

**Is the design approved?** Yes when the main file has an **Approved** line, or when `progress` is past `design`. With `risky work only`, approval is not needed.

**"Next" means do it.** Say in one line what the next step is, then start it. The approval that was given still covers it. Stop only for the reasons in [running.md](running.md) › When to stop.

**A named step is done alone.** "Write the technical spec" runs that step and stops, unless the user also asked to carry on. When an earlier step is missing, do that first and say so.

## Epics

An epic is a list of specs to create. It cannot be built, planned or archived itself.

When someone asks for the next step, or asks to build it, reply with a short overview and do not change the folder:

- each suggested spec: its name, slug, **Status** line, and what it covers
- each task, and which specs wait for it
- the suggested next one, as `/spec create spec for …`

Take the status only from the epic file. Say "not created yet" when a spec has no **Status** line. A task is done by hand or in a chat, and never gets a folder.
