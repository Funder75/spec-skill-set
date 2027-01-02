# Contributing

Thanks for helping with Spec. This repo ships the `/spec` skill for AI coding agents, with a small adapter per agent. It is not an npm package.

By participating, you agree to follow the [Code of Conduct](CODE_OF_CONDUCT.md).

## Ways to contribute

- **Bugs** — a check or approval that is skipped, a wrong size or status, or install problems. Use the Bug report issue template.
- **Ideas** — clearer stage copy, better templates, or workflow gaps. Use the Feature request template.
- **Docs** — README, `spec_docs/README.md`, or stage markdown that confuses humans or agents.
- **Code / skill changes** — edits under `skills/spec/` (stages, templates, checklists) and small supporting scripts.

Prefer a focused PR over a large rewrite. Open an issue first if the change would alter when the skill stops, the sizes, or the statuses.

## Development setup

Use any supported agent. See [`docs/hosts/`](docs/hosts/README.md) for install guides. Cursor needs 2.5+.

### Mechanical checks

Run the tests of the checker the same way CI does:

```bash
sh tests/run-fixtures.sh
```

It runs every folder in `tests/fixtures/`, once for each `awk` it finds (`gawk`, `mawk`, `original-awk`, `busybox`). Install more than one: a pattern that one `awk` does not know silently matches nothing. The finished examples in `skills/spec/examples/` must pass without a warning. Folders ending in `-ok` must pass and folders ending in `-fail` must fail. Each line of an `expected.txt` must appear in the output.

When `scripts/update-user-spec-skill.sh` changes, run its tests:

```bash
bash tests/update-user-spec-skill/run.sh
```

When `scripts/package-claude-account-skill.sh` changes, run its tests:

```bash
bash tests/package-claude-account-skill/run.sh
```

When templates, file names, `SCHEMA_VERSION` or `UPDATE_CHANGES.md` change, also run `./scripts/check-schema-version.sh`.

### Try skill changes live (`/spec`)

Install your checkout into the agent you use. This loads `/spec` and the `skills/spec-*/` shortcuts beside it:

```bash
./scripts/update-user-spec-skill.sh --host claude
```

Replace `claude` with `cursor`, `antigravity`, or `agents`, or pass `--skills-dir` for any other directory. With no option, the host is `cursor`. The script also removes leftover `spec_*` folders from the old shortcut names. Use `--dry-run` to preview and `--yes` to skip delete prompts. Start a new session afterward.

In Cursor you can also load a local plugin copy. See [Cursor](docs/hosts/cursor.md) for that, for Cloud Agent sync, and for a smoke test of the GitHub install.

### Keep the skill host-neutral

Files under `skills/` run on every agent.

- **Name a capability, not a tool.** Use the names in [`skills/spec/SKILL.md`](skills/spec/SKILL.md) › Host capabilities. A host tool or product may appear only as an example.
- **Give a fallback.** A step that needs an optional tool says what to do without it. The fallback keeps the same checks.
- **Put host details in the host guide.** Install paths, versions, and product quirks belong in `docs/hosts/` or the install script.

### Keep the skill short and plain

Every run reads these files, so each word costs time.

- **Say each rule once,** in the file that owns it, and link to it from elsewhere.
- **Write in everyday words.** What the skill says to users follows [`writing-style.md`](skills/spec/writing-style.md). Add a word that only insiders know to [`insider-words.txt`](skills/spec/insider-words.txt), and the checker warns about it.
- **No history and no rule numbers** in the instructions. Old names belong in [`old-folders.md`](skills/spec/old-folders.md).
- **Show, do not explain.** Agents copy what they see, so improve an [example](skills/spec/examples/) before you add a rule or a note to a template.
- **Think twice before adding a stop.** [`running.md`](skills/spec/running.md) lists when the skill may ask the user.

## Pull requests

1. Branch from `main`.
2. Keep the diff scoped — one concern per PR when practical.
3. Match the style of the existing stages and templates.
4. If you change agent behaviour, update the relevant file under `skills/spec/stages/` (or related skill docs), not only the top-level README.
5. Fill out the PR template and link any related issue.

### Version of the folder format

`skills/spec/SCHEMA_VERSION` matches `main` in most pull requests. When it changes, it must be exactly one higher.

Two places define the format:

- `skills/spec/templates/`
- the table under **File names** in `skills/spec/spec-docs.md`

When existing folders must change too, add a step to `skills/spec/UPDATE_CHANGES.md` and raise `SCHEMA_VERSION` by one. Otherwise, tick the **No schema bump** box in the pull request. Run `./scripts/check-schema-version.sh` locally before merge; `.github/workflows/schema-version.yml` runs the same check on PRs to `main`.

This rule is for this repository only. Keep it out of the skill itself.

## Security

Do not open public issues for vulnerabilities. See [SECURITY.md](SECURITY.md).

## Questions

Use [GitHub Issues](https://github.com/Funder75/spec-skill-set/issues) for discussion. For usage of `/spec` inside a project, start with that project's `spec_docs/README.md` and this repo's [README](README.md).
