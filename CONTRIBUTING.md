# Contributing

Thanks for helping with Spec. This repo ships the `/spec` skill for AI coding agents, with a small adapter per agent. It is not an npm package.

By participating, you agree to follow the [Code of Conduct](CODE_OF_CONDUCT.md).

## Ways to contribute

- **Bugs** — skill stages that skip a gate, wrong Kind / progress behaviour, or install/discovery issues. Use the Bug report issue template.
- **Ideas** — clearer stage copy, better templates, or workflow gaps. Use the Feature request template.
- **Docs** — README, `spec_docs/README.md`, or stage markdown that confuses humans or agents.
- **Code / skill changes** — edits under `skills/spec/` (stages, templates, checklists) and small supporting scripts.

Prefer a focused PR over a large rewrite. Open an issue first if the change would alter gates, Kind, or progress semantics.

## Development setup

Use any supported agent. See [`docs/hosts/`](docs/hosts/README.md) for install guides. Cursor needs 2.5+.

### Mechanical checks

Run the validate fixture suite locally the same way CI does (see `.github/workflows/validate-fixtures.yml`):

```bash
# expected exit 0 for tests/fixtures/*-ok/, non-zero for *-fail/
/bin/sh skills/spec/scripts/validate tests/fixtures/<slug>/
```

When `scripts/update-user-spec-skill.sh` changes, run its tests:

```bash
bash tests/update-user-spec-skill/run.sh
```

When contract paths, `SCHEMA_VERSION`, or `UPDATE_CHANGES.md` change, also run `./scripts/check-schema-version.sh`.

### Try skill changes live (`/spec`)

Install your checkout into the agent you use. This loads `/spec` and the thin `skills/spec-*/` peer skills beside it:

```bash
./scripts/update-user-spec-skill.sh --host claude
```

Replace `claude` with `cursor`, `antigravity`, or `agents`, or pass `--skills-dir` for any other directory. With no option, the host is `cursor`. Use `--dry-run` to preview and `--yes` to skip delete prompts. Start a new session afterward.

In Cursor you can also load a local plugin copy. See [Cursor](docs/hosts/cursor.md) for that, for Cloud Agent sync, and for a smoke test of the GitHub install.

### Keep the skill host-neutral

Files under `skills/` run on every agent.

- **Name a capability, not a tool.** Use the names in [`skills/spec/SKILL.md`](skills/spec/SKILL.md) › Host capabilities. A host tool or product may appear only as an example.
- **Give a fallback.** A step that needs an optional tool says what to do without it. The fallback keeps the same gates and checks.
- **Put host details in the adapter.** Install paths, versions, and product quirks belong in `docs/hosts/` or the install script.

## Pull requests

1. Branch from `main`.
2. Keep the diff scoped — one concern per PR when practical.
3. Match existing stage and template style (gates stay explicit; do not invent process in tip bullets alone).
4. If you change agent behaviour, update the relevant file under `skills/spec/stages/` (or related skill docs), not only the top-level README.
5. Fill out the PR template and link any related issue.

### Schema version and contract paths

`skills/spec/SCHEMA_VERSION` may match `main` on ordinary PRs (equal-ok). If the integer changes, it MUST be exactly `main + 1` — jumps and downgrades fail CI.

**Contract paths** for hop-or-acknowledge are only:

- `skills/spec/templates/` (seed files)
- the emitted role map (**D1 (role map)**) in `skills/spec/spec-docs.md`

When a PR changes those paths, either append a new hop block in `skills/spec/UPDATE_CHANGES.md` (and bump `SCHEMA_VERSION` when the hop advances the integer) **or** check the **No schema bump** box in the PR template. Run `./scripts/check-schema-version.sh` locally before merge; `.github/workflows/schema-version.yml` runs the same check on PRs to `main`.

This merge discipline stays in this repository. Do not put it in the shipped consumer skill Help body.

## Security

Do not open public issues for vulnerabilities. See [SECURITY.md](SECURITY.md).

## Questions

Use [GitHub Issues](https://github.com/Funder75/spec-skill-set/issues) for discussion. For usage of `/spec` inside a project, start with that project's `spec_docs/README.md` and this repo's [README](README.md).
