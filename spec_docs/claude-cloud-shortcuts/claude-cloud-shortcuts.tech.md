# Short commands in Claude cloud: technical spec

What people get is in the [design](./claude-cloud-shortcuts.design.md).

## Approach

The account upload becomes a Claude plugin that holds `spec` and every `spec-*` shortcut as neighbouring folders under `skills/`. That keeps the relative links in each shortcut working, the same way a local install does. The plugin name stays `spec`, so `/spec` keeps working. Claude Code also lets the bare name `/spec-create` run a plugin skill unless another command already uses that name. The packager still strips `disable-model-invocation` from every packed `SKILL.md`, because account uploads reject that field.

After the zip is built, the Spec plugin already on the Claude account is replaced with it. That account object is already a plugin named `spec`, even though today's packager still writes a single-skill `.skill` file.

**Files:**

- `scripts/package-claude-account-skill.sh`: build a plugin zip with `spec` and every shortcut, instead of a single-skill `.skill` file
- `.claude-plugin/plugin.json` (new, because a Claude account upload of several skills needs a plugin manifest): name `spec`
- `docs/hosts/claude-code.md`: account install, invoke, and cloud capability rows
- `README.md`: getting-started cloud sentence, Updates, and the Linear cloud-agent sentence
- `.github/PULL_REQUEST_TEMPLATE.md`: add the packager test to the test plan
- `docs/hosts/README.md`: list `.claude-plugin/` with the other host adapters, and name the Claude account plugin in the Claude Code row
- `CONTRIBUTING.md`: list the packager test next to the install-script test
- `tests/package-claude-account-skill/run.sh` (new, because the packager has no test today): build the zip from this repo and assert every skill folder is present
- `spec_docs/README.md`: add the packager test to the approved commands and the other-commands table
- `SECURITY.md`: list `.claude-plugin/` with the other agent adapters

**Copy this pattern:** `tests/update-user-spec-skill/run.sh` for pass/fail helpers. The packager test uses this repo's real `skills/` tree, not a fixture. Do not copy `.cursor-plugin/plugin.json` › `name`. That file names the Cursor plugin `spec-skill-set`. The Claude plugin name stays `spec`.

- The packager still takes an optional output directory: `${1:-$ROOT/dist-claude-upload}`. A custom directory still writes `spec-plugin.zip` inside it.
- Keep `mkdir -p` for the output directory. Keep `REV` as `git rev-parse --short HEAD`, or `unknown` when git cannot give a revision.
- Output file: `spec-plugin.zip`. Stop writing `spec.skill`. Delete `spec.skill` and any previous `spec-plugin.zip` in the output directory before writing the new zip. If packing fails after the zip is written, delete that zip.
- Zip the plugin contents, not a wrapping folder. The archive holds `.claude-plugin/plugin.json` and `skills/<name>/…` at the top. Claude also accepts a wrapping folder.
- Copy `.claude-plugin/plugin.json` from the repo. Do not generate it in the packager. If that file is missing, exit 1 with `Missing $ROOT/.claude-plugin/plugin.json`.
- Manifest contents:

```json
{
  "name": "spec",
  "displayName": "Spec",
  "description": "Short specs for coding agents: questions early, then it is built, checked and archived"
}
```

- Leave out `version`, `author`, `license`, `repository`, `homepage`, `keywords` and `skills`. `name` is the only required field. The default `skills/` scan already loads neighbouring skill folders.
- Pack every file in `skills/spec/`, including stages, templates, scripts, examples and assets. Pack every `skills/spec-*` folder that has a `SKILL.md`. A `spec-*` folder with no `SKILL.md` is skipped. A leftover `spec_*` folder is not packed. Keep excluding `.DS_Store` in `rsync` and `zip`.
- Each packed `SKILL.md` keeps every frontmatter key except `disable-model-invocation`. Today those files only have `name`, `description` and `disable-model-invocation`. Local copies keep `disable-model-invocation`. Packed copies drop it, so Claude may start a packed skill on its own when the description matches. That is already true of `/spec` on the account.
- If `skills/spec/SKILL.md` is missing, exit 1 with `Missing $ROOT/skills/spec/SKILL.md`.
- After packing, exit 1 if any packed `SKILL.md` still contains `disable-model-invocation`, printing `Packed SKILL.md still has disable-model-invocation: <path>`. `<path>` is the zip-relative path. Exit 1 on the first missing required path, printing `Zip is missing <path>` with the zip-relative path. Required paths: `.claude-plugin/plugin.json`, `skills/spec/SKILL.md`, `skills/spec/SCHEMA_VERSION`, `skills/spec/scripts/validate`, `skills/spec-create/SKILL.md`. If both the repo manifest and `skills/spec/SKILL.md` are missing, the missing `SKILL.md` error wins, because that check runs first.
- If `python3`, `rsync` or `zip` is missing, or the zip cannot be written, the script fails with a non-zero exit and writes no `Wrote` line. `set -euo pipefail` is enough. No extra pre-check is required.
- Keep printing `Wrote $OUT_FILE (from $REV)`. Then print: `Upload $OUT_FILE at https://claude.ai/plugins with Add, then Upload plugin.` Then print: `If Spec is still a skill, delete it first. Then upload the zip as a plugin, leave Spec enabled, and start a new cloud session. The short commands are in that zip.`
- The test builds the zip into a temporary directory with the packager, then runs `unzip -l` for names and unpacks the zip to read file contents.
- It asserts these zip paths: `skills/spec/SKILL.md`, `skills/spec-create/SKILL.md`, `skills/spec-create-epic/SKILL.md`, `skills/spec-explore/SKILL.md`, `skills/spec-next/SKILL.md`, `skills/spec-promote/SKILL.md`, `skills/spec-implement/SKILL.md`, `skills/spec-auto-continue/SKILL.md`, `skills/spec-audit/SKILL.md`, `skills/spec-archive/SKILL.md`, `skills/spec-update/SKILL.md`, `skills/spec-bootstrap/SKILL.md`, `skills/spec-fill-conventions/SKILL.md` and `skills/spec-linear-sync/SKILL.md`.
- It asserts that no path contains `spec_`. Packed `SKILL.md` files have no `disable-model-invocation`. Plugin `name` is `spec`. `skills/spec-create/SKILL.md` still points at `../spec/SKILL.md`.
- It does not plant a leftover `spec_*` folder. Run it with `bash tests/package-claude-account-skill/run.sh`. It is not added to CI, the same as the install-script test.
- Local install with `scripts/update-user-spec-skill.sh --host claude` stays as it is.

### Docs

- `docs/hosts/claude-code.md` account section: keep the packager command. The current Spec item is a skill, and a plugin zip cannot replace a skill. Delete that skill, then upload `dist-claude-upload/spec-plugin.zip` at `https://claude.ai/plugins` with Add, then Upload plugin. Leave Spec enabled, and start a new cloud session. Say that `/spec` and the short commands work in cloud and Cowork. Keep the project-install path for a team repo, or for a cloud session of that repository only.
- `docs/hosts/claude-code.md` Invoke: local copies still set `disable-model-invocation: true`. Packed account copies drop that field.
- `docs/hosts/claude-code.md` Capabilities cloud row: enable the account plugin, or commit the skill under the project's `.claude/skills/`.
- `docs/hosts/claude-code.md`: keep `There is no plugin marketplace entry for Claude Code yet.` Marketplace publishing is out of scope.
- `README.md` getting started: keep the Claude Code table row for the local script. A team still installs into a project. A personal Claude cloud session uses the account plugin in the Claude Code guide.
- `README.md` Updates: after a repo change, rebuild `spec-plugin.zip` and upload it again to refresh cloud sessions.
- `README.md` Linear cloud agents: a Claude cloud session can load the account plugin. Other cloud machines still need the skill in the repo.
- `.github/PULL_REQUEST_TEMPLATE.md`: when the packager changes, run `bash tests/package-claude-account-skill/run.sh`.
- `docs/hosts/README.md`: host adapter list includes `.claude-plugin/`. Claude Code skills directory cell also names the claude.ai account plugin.
- `CONTRIBUTING.md`: when `scripts/package-claude-account-skill.sh` changes, run `bash tests/package-claude-account-skill/run.sh`.
- `spec_docs/README.md` approved commands: `bash tests/package-claude-account-skill/run.sh`: test the Claude account packager. Other-commands row: Test the Claude packager, same command, run when the packager changes, not in CI. Do not add it to the Checks table. Leave `skills/spec/templates/spec-docs-readme.md` unchanged: that template is generic.

### Account upload and live check

- The current Spec item on the account is a skill. Claude refuses to replace a skill with a zip that contains `.claude-plugin/plugin.json`. Delete that skill, then upload `dist-claude-upload/spec-plugin.zip` at `https://claude.ai/plugins` with Add, then Upload plugin. The upload worked when the Spec page lists `spec-create` beside `spec`. Leave Spec enabled. Cowork uses the same account plugin. Later updates can use Upload new version on the plugin.
- If the upload page needs a sign-in this session cannot complete, stop and ask the user to upload the zip.
- Live check, in a new Claude Code cloud session on this repository if it can be opened, otherwise on any repository: type `/spec-create create a spec for a readme typo`. The session must start the create flow, and must not say that `/spec-create` is not installed. Then confirm `/spec help` still works. Open the `/` command list and confirm the other short commands are there. Then run `/spec-explore` with a small idea.
- If this session cannot open that cloud session, the check waits for the user.

## Risks

- **Claude account upload.** Replacing the Spec plugin changes what cloud sessions load. The user already said yes to that upload.
- **Command names.** A plugin skill can also appear as `/spec:spec-create`. The short name `/spec-create` must still work, as it does for `/spec` today. Claude Code runs the bare name unless another command already uses it.
