# Claude Code

## Install for yourself

From a checkout of this repo:

```bash
./scripts/update-user-spec-skill.sh --host claude
```

This copies `skills/spec` and the `spec-*` peers into `~/.claude/skills`, or into `$CLAUDE_CONFIG_DIR/skills` when that variable is set. Run it again to update.

Claude Code normally picks up new skills in the running session. If `/spec` is not listed, run `/reload-skills` or start a new session.

## Install in a project

Do this to share the skill with a team. It is also needed for Claude Code cloud sessions, which do not load `~/.claude/skills`:

```bash
./scripts/update-user-spec-skill.sh --skills-dir /path/to/project/.claude/skills
```

Commit the result in that project. When the same skill exists in both places, Claude Code runs the personal copy, so update both together.

## Invoke

Put the command at the start of the message: `/spec`, `/spec create …`, or a shortcut such as `/spec-create`. The skills set `disable-model-invocation: true`, so Claude does not start them on its own.

## Capabilities

| Capability | In Claude Code |
| ---------- | -------------- |
| Asking questions | AskUserQuestion, for up to four questions. More come as a numbered list |
| Fresh agents to read, build and review | Subagents |
| Cloud agent | Claude Code cloud session. Commit the skill to the project first |

There is no plugin marketplace entry for Claude Code yet.

## Linear

Connect the Linear MCP server in Claude Code before using the Linear sync. A cloud session needs its own Linear connection.
