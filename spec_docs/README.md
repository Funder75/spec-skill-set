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

schema_version: 4

Check with me: design only

### Work items

This repo has no ticket system. Specs come from chat or documents.

### Checks

| Difficulty | Command |
| ---------- | ------- |
| All | `/bin/sh skills/spec/scripts/validate spec_docs/<slug>/` |

Run from the repo root, with the folder name for `<slug>`. When the work changes the checker or a template, also run `sh tests/run-fixtures.sh` and `./scripts/check-schema-version.sh`.

### Complexity hotspots

### Stack notes for spec docs

- **UI library:** none
- **Data access:** none
- **Validation:** none
- **Errors:** none
- **i18n:** none

### Documenting changes

- **Policy:** always when behaviour changes
- **Project docs:** `README.md` and related paths
- **Code docs:** none
- **Other markdown:** `spec_docs/README.md` and `skills/spec/templates/spec-docs-readme.md`, when file names, statuses or settings change

### Other commands

| Task | Command | Notes |
| ---- | ------- | ----- |
| Update user skill | `./scripts/update-user-spec-skill.sh` | Copies `skills/spec` and the `skills/spec-*/` peers into an agent's skills directory. `--host cursor\|claude\|antigravity\|agents` or `--skills-dir`; default `cursor`. See `docs/hosts/` |
| Test the checker | `sh tests/run-fixtures.sh` | Runs in CI, once for each `awk` it finds |
| Test the install script | `bash tests/update-user-spec-skill/run.sh` | Run when `scripts/update-user-spec-skill.sh` changes. Not in CI |
| Check schema version (maintainers) | `./scripts/check-schema-version.sh` | The version may match `main` or be one higher. Needed when templates or file names change. Runs in CI for this repo only |
