# Contributing

Thanks for helping with Spec. This repo is a Cursor plugin that ships the `/spec` skill — not an npm package.

By participating, you agree to follow the [Code of Conduct](CODE_OF_CONDUCT.md).

## Ways to contribute

- **Bugs** — skill stages that skip a gate, wrong Kind / progress behaviour, or install/discovery issues. Use the Bug report issue template.
- **Ideas** — clearer stage copy, better templates, or workflow gaps. Use the Feature request template.
- **Docs** — README, `spec_docs/README.md`, or stage markdown that confuses humans or agents.
- **Code / skill changes** — edits under `skills/spec/` (stages, templates, checklists) and small supporting scripts.

Prefer a focused PR over a large rewrite. Open an issue first if the change would alter gates, Kind, or progress semantics.

## Development setup

Requires [Cursor](https://cursor.com) 2.5+.

### Mechanical checks

Run the validate fixture suite locally the same way CI does (see `.github/workflows/validate-fixtures.yml`):

```bash
# expected exit 0 for tests/fixtures/*-ok/, non-zero for *-fail/
/bin/sh skills/spec/scripts/validate tests/fixtures/<slug>/
```

When contract paths, `SCHEMA_VERSION`, or `UPDATE_CHANGES.md` change, also run `./scripts/check-schema-version.sh`.

### Try skill changes live (`/spec`)

Prefer one of these — both load `/spec` and the thin `skills/spec-*/` peer skills beside it (not a renamed skill):

1. **Local plugin copy** — clone or copy this repo into `~/.cursor/plugins/local/spec-skill-set` (a real directory; a symlink elsewhere is rejected), then Developer: Reload Window. Plugin `"skills": "./skills/"` exposes the umbrella and peer folders together. See the README **Updates** section.
2. **User-level skill** — from this checkout:

   ```bash
   ./scripts/update-user-spec-skill.sh
   ```

   Use `--dry-run` to preview, `--yes` to skip delete prompts. Reload the window afterward. This copies `skills/spec` into `~/.cursor/skills/spec` and, when destination is omitted, also syncs discovered `skills/spec-*/` peers into `~/.cursor/skills/<peer>/`, Agent Store siblings beside an existing `skills/spec`, and `~/.grok/agent-host-daemon/cursor_agent_stores/*/files/skills/` when that Cloud Agent sync folder already exists. `~/.cursor/skills` is not uploaded again after Sync Skills for Cloud Agents is turned on; the grok folder is the copy Cloud Agents read. This does not change a Spec plugin install under `~/.cursor/plugins/`. Start a new Cloud Agent after the app has been open a couple of minutes.

### Install from GitHub (smoke-test)

```text
/add-plugin spec-skill-set@https://github.com/Funder75/spec-skill-set
```

GitHub installs can stay pinned to the first-install commit; see the README **Updates** section if you need a newer revision.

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
