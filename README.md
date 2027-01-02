# Spec

Short specs for AI coding agents. Describe a change and answer a few questions early. The agent writes the spec, builds it, checks it and reports back. You run it with the `/spec` skill, and the specs live as markdown in your repo.

It is built for any agent that can load a skill. Cursor is the original host, and Claude Code is supported. Antigravity and other agents have install guides but are not tested yet. The workflow is the same everywhere.

**Not done yet:** a new product name, marketplace listings beyond a GitHub install, and trackers other than Linear.

## Getting started

| Agent | Install | Guide |
| ----- | ------- | ----- |
| Cursor (2.5+) | `/add-plugin spec-skill-set@https://github.com/Funder75/spec-skill-set` | [Cursor](docs/hosts/cursor.md) |
| Claude Code | `./scripts/update-user-spec-skill.sh --host claude` | [Claude Code](docs/hosts/claude-code.md) |
| Google Antigravity (untested) | `./scripts/update-user-spec-skill.sh --host antigravity` | [Antigravity](docs/hosts/antigravity.md) |
| Other agents (untested) | `./scripts/update-user-spec-skill.sh --host agents` | [Other agents](docs/hosts/other.md) |

Script installs run from a clone of this repo:

```bash
git clone https://github.com/Funder75/spec-skill-set
cd spec-skill-set
```

To share the skill with a team, install it into a project. A personal Claude cloud session uses the account plugin in the [Claude Code](docs/hosts/claude-code.md) guide. `--skills-dir` takes any skills directory:

```bash
./scripts/update-user-spec-skill.sh --skills-dir /path/to/project/.claude/skills
```

Then start a new session and run `/spec help`.

### What your agent needs

The agent must be able to read files, edit files, and run a shell. Other tools are optional, and the checks stay the same without them:

| Tool | With it | Without it |
| ---- | ------- | ---------- |
| Question tool | Questions appear as choices to pick | A numbered list in chat. Reply "go", or say what to change |
| Subagents | A fresh agent reads the documents, builds each phase and reviews it | One session does it all, and reads the files again before each step |
| Cloud runner | A phase can run remotely when you ask | Phases run in your local checkout |

See [`docs/hosts/`](docs/hosts/README.md) for what each agent has, a smoke test, and how to add an agent.

### Updates

- **Script installs:** pull this repo and run the same command again.
- **Cursor plugin:** GitHub installs can stay pinned to the first commit. See [Cursor](docs/hosts/cursor.md#update-the-plugin) for the workaround.
- **Claude account plugin:** after a repo change, rebuild `spec-plugin.zip` and upload it again to refresh cloud sessions.

## How to use

Run `/spec` in a project. Saying "spec" in a sentence does not start it. If your agent has no slash commands, see [Other agents](docs/hosts/other.md#invoke).

```text
/spec create Let people export the booking list
```

1. **The agent does its homework.** It reads your code, tries out what is uncertain, and picks a size. You can overrule it.
2. **It asks early.** Every question that could change the spec comes before the design is settled, with a suggested answer. Reply "go" to accept them.
3. **You see the design once,** unless you chose to go all the way.
4. **It builds and checks.** Agents review the documents and the code along the way.
5. **You get one message at the end:** what changed, how it was checked, what was decided for you, and what is worth a look.

### Four sizes

| Size | For | What is written |
| ---- | --- | --------------- |
| **No spec** | A change you can describe in a sentence or two | Nothing |
| **Small** | One visible result that follows an existing pattern, with nothing risky | One page |
| **Medium** | Real design choices, but one session can build it | A design, a technical spec and a list of checks |
| **Large** | Several sessions, or parts that must be checked separately | The same, with phases |

A small spec that turns out to be bigger stops, says why, and becomes the start of a design. See a finished example of each: [small](skills/spec/examples/desk-photo/desk-photo.md), [medium](skills/spec/examples/double-booking/double-booking.design.md), [large](skills/spec/examples/booking-reminders/booking-reminders.design.md).

### How far it goes without stopping

You choose this at the start of each spec:

| Option | Where it stops for you |
| ------ | ---------------------- |
| **Step by step** | At the design, the technical spec, the plan and the result |
| **Auto until ready to build** | At the design, and at the plan before it builds |
| **Auto all the way** | Nowhere. Best for small, low-risk work, because you see the design only when it is built |

On a small page, design and plan are the same thing, so that is one stop.

Whatever you choose, it always asks before anything risky, unless you already answered in the interview: sign-in and secrets, stored data, deleting or overwriting files, changes that other systems depend on, new packages, and commits, branches or pull requests. It also asks when an answer would change what users get, or would be costly to undo. It decides the rest itself and lists those choices for you.

### Commands

Say what you want after `/spec`, or use a shortcut:

| Shortcut | What it does |
| -------- | ------------ |
| `/spec` | Takes any request. `/spec help` explains the rest |
| `/spec-explore` | Finds out whether an idea needs a spec |
| `/spec-create` | Creates a spec of any size |
| `/spec-create-epic` | Creates a list of specs for something too big for one |
| `/spec-next`, `/spec-implement` | Carries on from wherever a spec stopped |
| `/spec-promote` | Writes only the next document, then stops |
| `/spec-auto-continue` | Carries on until the plan is ready, and stops before building |
| `/spec-audit` | Reviews a spec and its code. Changes nothing |
| `/spec-archive` | Finishes a spec and moves it to `archive/` |
| `/spec-fill-conventions` | Fills in the project settings from your repo, and asks you to confirm |
| `/spec-update` | Updates spec folders from an older version |
| `/spec-linear-sync` | Creates or repairs the link with Linear |
| `/spec-bootstrap` | Sets up `spec_docs/` for the first time |

Add "as small", "as medium", "as large", "as bugfix" or "as feature" when you want to decide that yourself.

### What is in `spec_docs/`

One folder per change, named `spec_docs/<slug>/`. Finished work moves to `spec_docs/archive/`.

- **`<slug>.design.md`** says what will change, and why. Read this first.
- **`<slug>.tech.md`** says how it will be built.
- **`<slug>.md`** says where the work is and how it went. For a small change it is the only file.
- **`<slug>.epic.md`** lists the specs of an epic.

Beside the folders:

- **`backlog.md`** holds everything that has no spec yet: ideas, chores, and follow-ups from finished specs. Write there in any form.
- **`README.md`** holds the project settings: your ticket system, the commands that check your code, and the commands you have approved.

A package in the repo may have its own `spec_docs/`.

A bug fix describes what happens now, what should happen and what must stay the same. One of its tests must fail without the fix and pass with it.

### Epics

Use an epic when something is too big for one spec. Say `/spec create epic`. You approve a list of suggested specs and tasks. Then create them one at a time with `/spec create spec for`, naming the epic and the entry. An epic is never built itself. Tasks are things you do by hand or in a chat.

### Updating from an older version

Folders from version 3 keep working. Run `/spec update` to move them to the shorter layout, and to get a `backlog.md`. It shows you each rewritten design before it goes on. Archived folders are never touched. [Old and new names](skills/spec/old-folders.md) are listed side by side.

### Check a folder by hand

```bash
/bin/sh <skill-root>/scripts/validate --check-paths spec_docs/<slug>/
```

In this repo the script is `skills/spec/scripts/validate`. In your project it is in the installed skill, for example `~/.claude/skills/spec/scripts/validate`. It finds mistakes a script can find, such as blanks nobody filled in, results no phase delivers, broken links, and ticked checks that do not say how they were checked. Lines that start with `warning:` are advice on wording and never fail the check. `--check-paths` also checks that the files named in the technical spec exist.

## Linear

Optional. The repo is the original, and Linear shows a copy: an issue per spec, a sub-issue per phase, and their status.

- **Connect Linear in your agent** and fill in **Work items** in the project settings. Until then the skill says once that it skips Linear, and carries on.
- **Start from a ticket** with `/spec create from ABC-12`. Its criteria become the results to reach, and the ticket gets a comment with the folder's path.
- **Status follows by itself** when a spec or phase moves. Sub-issues are marked as blocked while they wait for another phase.
- **`/spec linear sync`** creates missing issues and repairs links. It asks once what the description in Linear should say: a short summary, the full text, your own words, or no change.
- **Epics** become a Linear project or an issue, as you choose. Their specs go under it.
- **Edit the markdown, not Linear.** Text in Linear is never copied back.
- **Cloud agents.** To have one build a phase, assign its sub-issue yourself and mention `/spec implement`. A Claude cloud session can load the account plugin. Other cloud machines still need the skill in the repo. The sub-issue only points to the plan in the repo, so editing it does not change the work. Linear often needs a separate sign-in there. If it has none, run `/spec linear sync` from your own machine afterwards.

## Contribute

See [`CONTRIBUTING.md`](CONTRIBUTING.md) for fixture checks, trying changes in your own agent, and PR expectations. Please follow the [Code of Conduct](CODE_OF_CONDUCT.md). Security reports go through [`SECURITY.md`](SECURITY.md), not public issues.

## License

MIT. See [`LICENSE`](LICENSE).
