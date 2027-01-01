# Spec docs

Short specs for changes to this project, one folder per change. The `/spec` skill writes and reads them: [how it works](https://github.com/Funder75/spec-skill-set#how-to-use).

- **To see what a change does,** read `<slug>/<slug>.design.md`, or `<slug>/<slug>.md` for a small change.
- **To see how far it is,** read the top of `<slug>/<slug>.md`.
- **Ideas and work without a spec** are in [backlog.md](./backlog.md). Write there in any form.
- **Finished work** is in `archive/`.

## Project conventions

<!-- The skill looks here for facts about this project. {{…}} means nobody has filled it in. `none` means there is no such thing.
     Run /spec-fill-conventions to fill it in. Keep the headings and field names. Remove these comments. -->

schema_version: {{n}}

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

<!-- Commands that prove a change works. Add an "Extra care" row only when risky work needs a slower or wider check.
     `none` means there is no command: the checks in the plan then name another proof. -->

| When | Command |
| ---- | ------- |
| All | {{command, or none}} |

{{Where to run it, and what it needs.}}

### Approved commands

<!-- Commands the agent may run without asking, beyond building and testing. The agent adds to this when you approve one. -->

- `{{command}}`: {{what it is for}}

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
