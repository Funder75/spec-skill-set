# Hosts

A **host** is the coding agent that loads this skill. The workflow is the same on every host. Only three things differ: where the skill is installed, how you invoke it, and which optional tools the agent has.

| Host | Guide | Skills directory | Tested |
| ---- | ----- | ---------------- | ------ |
| Cursor | [cursor.md](cursor.md) | Plugin, or `~/.cursor/skills` | Original host |
| Claude Code | [claude-code.md](claude-code.md) | `~/.claude/skills` or `<project>/.claude/skills` | Partly (2.1.358): steps 1 and 2 below, and implement without subagents |
| Google Antigravity | [antigravity.md](antigravity.md) | `~/.gemini/config/skills` or `<project>/.agents/skills` | Not yet; paths come from vendor docs |
| Any other agent | [other.md](other.md) | `~/.agents/skills` or your agent's own directory | Not yet |

## What is portable and what is not

- **Portable:** everything under `skills/`. That is the stages, templates, checklists, the validate script, and the thin `spec-*` peers. The same files are installed on every host.
- **Host adapter:** `.cursor-plugin/`, the `--host` targets in `scripts/update-user-spec-skill.sh`, and the guides in this folder.

Host names and tool names stay out of the stage files. The skill names a capability instead, and gives a fallback for a host that lacks it. The contract is in [`skills/spec/SKILL.md`](../../skills/spec/SKILL.md) › Host capabilities.

## Install the whole family

Keep `spec/` and the `spec-*/` peers side by side in one skills directory. Each peer reads `../spec/SKILL.md`, so a peer without `spec/` beside it does not work.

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

1. **Loads.** `/spec help` describes the lifecycle and writes nothing.
2. **Peer resolves.** `/spec-explore` with a small idea reads the shared skill, returns one outcome, and writes nothing under `spec_docs/`.
3. **Asks.** `/spec-create` with a small idea asks its closed questions with the host's question tool, or as a lettered list.
4. **Validates.** After create, the agent runs `scripts/validate` from the installed skill folder.
5. **Implements.** On a plan with two or more phases, `/spec-implement` uses a subagent, or offers a new session with a phase brief.
