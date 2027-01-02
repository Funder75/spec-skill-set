# Spec docs

Short specs for changes to this project, one folder per change. The `/spec` skill writes and reads them: [how it works](../README.md#how-to-use).

- **To see what a change does,** read `<slug>/<slug>.design.md`, or `<slug>/<slug>.md` for a small change.
- **To see how far it is,** read the top of `<slug>/<slug>.md`.
- **Ideas and work without a spec** are in [backlog.md](./backlog.md). Write there in any form.
- **Finished work** is in `archive/`.

## Project conventions

schema_version: 4

### Work items

This repo has no ticket system. Specs come from chat or documents.

### Checks

| When | Command |
| ---- | ------- |
| All | `/bin/sh skills/spec/scripts/validate spec_docs/<slug>/` |

Run from the repo root, with the folder name for `<slug>`. When the work changes the checker or a template, also run `sh tests/run-fixtures.sh` and `./scripts/check-schema-version.sh`.

### Approved commands

- `sh tests/run-fixtures.sh`: test the checker
- `bash tests/update-user-spec-skill/run.sh`: test the install script
- `bash tests/package-claude-account-skill/run.sh`: test the Claude account packager
- `./scripts/check-schema-version.sh`: check the version of the folder format

### Complexity hotspots

- `skills/spec/scripts/validate`: it must work in every `awk`. A pattern that one of them does not know matches nothing, without an error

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
- **Other markdown:** `spec_docs/README.md` and `skills/spec/templates/spec-docs-readme.md`, when settings change

### Other commands

| Task | Command | Notes |
| ---- | ------- | ----- |
| Update user skill | `./scripts/update-user-spec-skill.sh` | Copies `skills/spec` and the `skills/spec-*/` shortcuts into an agent's skills directory. `--host cursor\|claude\|antigravity\|agents` or `--skills-dir`; default `cursor`. See `docs/hosts/` |
| Test the checker | `sh tests/run-fixtures.sh` | Runs in CI, once for each `awk` it finds |
| Test the install script | `bash tests/update-user-spec-skill/run.sh` | Run when `scripts/update-user-spec-skill.sh` changes. Not in CI |
| Test the Claude packager | `bash tests/package-claude-account-skill/run.sh` | Run when `scripts/package-claude-account-skill.sh` changes. Not in CI |
| Check schema version (maintainers) | `./scripts/check-schema-version.sh` | The version may match `main` or be one higher. Needed when templates or file names change. Runs in CI for this repo only |
