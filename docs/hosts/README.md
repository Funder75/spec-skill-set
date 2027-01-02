# Hosts

A **host** is the coding agent that loads this skill. The workflow is the same on every host. Only three things differ: where the skill is installed, how you invoke it, and which optional tools the agent has.

| Host | Guide | Skills directory | Tested |
| ---- | ----- | ---------------- | ------ |
| Cursor | [cursor.md](cursor.md) | Plugin, or `~/.cursor/skills` | Original host |
| Claude Code | [claude-code.md](claude-code.md) | `~/.claude/skills`, `<project>/.claude/skills`, or the claude.ai account plugin | Partly, before version 4 of the folder format (2.1.358): steps 1 and 2 below, and building without subagents |
| Google Antigravity | [antigravity.md](antigravity.md) | `~/.gemini/config/skills` or `<project>/.agents/skills` | Not yet; paths come from vendor docs |
| Any other agent | [other.md](other.md) | `~/.agents/skills` or your agent's own directory | Not yet |

## What is portable and what is not

- **Portable:** everything under `skills/`. That is the stages, templates, checklists, the checker, and the `spec-*` shortcuts. The same files are installed on every host.
- **Host adapter:** `.cursor-plugin/`, `.claude-plugin/`, the `--host` targets in `scripts/update-user-spec-skill.sh`, and the guides in this folder.

Host names and tool names stay out of the stage files. The skill names a capability instead, and gives a fallback for a host that lacks it. The contract is in [`skills/spec/SKILL.md`](../../skills/spec/SKILL.md) › Host capabilities.

## Install the whole family

Keep `spec/` and the `spec-*/` shortcuts side by side in one skills directory. Each shortcut reads `../spec/SKILL.md`, so one without `spec/` beside it does not work. The install script removes leftover `spec_*` folders from the old shortcut names.

Install into **one** directory per agent. Some agents also read other agents' directories. Cursor, for example, may also load `~/.agents/skills` and `~/.claude/skills`. If you install for several agents on one machine, `/spec` may be listed more than once. The copies are identical when you update them together:

```bash
./scripts/update-user-spec-skill.sh --host cursor,claude
```

## Add a host

1. Try it with `--skills-dir`, using the agent's own skills directory.
2. Run the smoke test below.
3. Add a guide here and a row in the table. Add a `--host` name to the script when the path is documented by the vendor, with a case in `tests/update-user-spec-skill/run.sh`.

### Smoke test

Run these in a scratch repo:

1. **Loads.** `/spec help` explains how it works and writes nothing.
2. **Shortcut works.** `/spec-explore` with a small idea gives one answer and writes nothing.
3. **Small.** `/spec-create` with a small change writes one page, asks for one "go", builds, and ends with one message.
4. **Larger.** `/spec-create` with a larger change reads the code, then asks its questions with suggested answers, including how far to go. With "auto until ready to build" it shows the design once and the plan once.
5. **Checks.** The agent runs `scripts/validate` from the installed skill folder after each document.
6. **Fresh agents.** With two or more phases, each is built and reviewed by a fresh agent, or in the same session when the host has none.

Count the questions that come after the design was approved. Without risky work, the only one should be to start the build.
