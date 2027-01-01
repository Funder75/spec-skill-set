# Spec docs

Short specs for changes to this project. Each folder is one change: what it does, why, and how it turned out. The `/spec` skill writes and reads them.

## How it works

1. Describe a change: `/spec create …`. You get one page for a small change, or a full design for a larger one.
2. You get at most one message with questions, each with a suggested answer. Reply "go" to accept them all.
3. You approve once. Then the change is built, checked and archived.
4. You get one message at the end: what changed, how it was checked, what was assumed, and what is worth a look.

The work still stops for anything risky: sign-in and permissions, stored data, deleting things, changes that other systems depend on, new dependencies, and commits or pull requests.

**To be asked more or less often,** change **Check with me** below, or say "check every step" or "just run it" in a request.

## What is in a folder

| File | What it is |
| ---- | ---------- |
| `<slug>/<slug>.md` | The one page of a small change. For a larger one: status, plan, checks and results |
| `<slug>/<slug>.design.md` | What people get, and why. Read this first |
| `<slug>/<slug>.tech.md` | Where the change lands in the code. For developers |
| `<slug>/<slug>.wire.html` | A rough sketch of a screen. Optional |
| `<slug>/<slug>.epic.md` | A list of specs to create, for something too big for one |
| `archive/<slug>/` | Finished work |

Each file says at the top of `<slug>.md` how far it is: `design`, `tech`, `plan`, `implementing` or `archived`.

**Names such as `G1 (room order)`** link a goal to the phase and the check that deliver it. You can skip them when you read.

**`[SUGGESTION: …]`** marks text that nobody has accepted yet.

## Project conventions

<!-- The skill looks here for facts about this project. {{…}} means nobody has filled it in. `none` means there is no such thing.
     Run /spec-fill-conventions to fill it in. Keep the headings and field names. Remove these comments. -->

schema_version: {{n}}

Check with me: design only

<!-- One of:
       every step        ask after the design, the technical spec, the plan, each phase, and before archiving
       design only       ask once, to approve the design. This is the default
       risky work only   ask for nothing except risky work and questions that matter -->

### Work items

<!-- No ticket system: replace everything here with
     "This repo has no ticket system. Specs come from chat or documents." -->

- **Linear project:** {{id, or n/a}}
- **Team:** {{name or id}}
- **Fetch:** {{how to read a ticket, for example Linear's `get_issue`}}
- **Tracker Spec Progress → state/label map:** {{design → …; tech → …; plan → …; implementing → …; archived → …}}
- **Tracker Phase status → state map:** {{Not started → …; Started → …; Reviewing → …; Waiting for you → …; Done → …; Deferred → …; Blocked → …; Removed → …}}
- **Needs you → label map:** {{yes → …; no → …}}
- **Optional design-stage label:** {{label, or omit}}
- **Optional default `[repo=…]`:** {{owner/name, or omit}}

### Checks

<!-- Commands that prove a change works. Use one All row, or one row each for Low, Medium and High difficulty.
     `none` means there is no command: the checks in the plan then name another proof. -->

| Difficulty | Command |
| ---------- | ------- |
| All | {{command, or none}} |

{{Where to run it, and what it needs.}}

### Complexity hotspots

<!-- Places where a change is harder than it looks. May stay empty. -->

- {{area, and why}}

### Stack notes for spec docs

- **UI library:** {{library, and where its documentation is}}
- **Data access:** {{how the code reads and writes data}}
- **Validation:** {{how outside data is checked}}
- **Errors:** {{how expected failures are handled}}
- **i18n:** {{where user-facing texts live, or none}}

### Documenting changes

- **Policy:** {{when a change must be documented, or none}}
- **Project docs:** {{files, or none}}
- **Code docs:** {{style and where, or none}}
- **Other markdown:** {{files, or none}}

### Other commands

| Task | Command | Notes |
| ---- | ------- | ----- |
| {{dev server}} | {{…}} | {{…}} |
