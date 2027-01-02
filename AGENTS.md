# Repository guidelines

This repository ships the `/spec` skill (`skills/spec/` and `skills/spec-*/` shortcuts) for AI coding agents, along with host adapters and tests. See `CONTRIBUTING.md` for full contributor guidelines.

## Folder format version (this repo only)

Applies when editing `skills/spec/templates/`, `skills/spec/spec-docs.md`, `skills/spec/SCHEMA_VERSION`, or `skills/spec/UPDATE_CHANGES.md`.

Two places define the format of a spec folder: `skills/spec/templates/`, and the table under **File names** in `skills/spec/spec-docs.md`. When you change one of them, do one of these:

1. Existing folders must change too: add a step to `skills/spec/UPDATE_CHANGES.md` and raise `skills/spec/SCHEMA_VERSION` by exactly one.
2. They need not: tick **No schema bump** in the pull request.

Then run:

```bash
./scripts/check-schema-version.sh
```

Keep this rule out of the skill itself (`skills/spec/`).

## Host neutrality

Files under `skills/` run on every supported agent:

- Name capabilities (from `skills/spec/SKILL.md` › Host capabilities), not host-specific tool or product names, and always provide a fallback.
- Put host-specific install paths, versions, and product quirks in `docs/hosts/` or `scripts/update-user-spec-skill.sh`.

## Mechanical checks

- `sh tests/run-fixtures.sh` — run when the checker, templates, examples, or fixtures change.
- `bash tests/update-user-spec-skill/run.sh` — run when `scripts/update-user-spec-skill.sh` changes.
- `bash tests/package-claude-account-skill/run.sh` — run when `scripts/package-claude-account-skill.sh` changes.
- `./scripts/check-schema-version.sh` — run when templates, file names, `SCHEMA_VERSION`, or `UPDATE_CHANGES.md` change.
