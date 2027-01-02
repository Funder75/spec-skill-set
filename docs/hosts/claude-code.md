# Claude Code

## Install for yourself

From a checkout of this repo:

```bash
./scripts/update-user-spec-skill.sh --host claude
```

This copies `skills/spec` and the `spec-*` peers into `~/.claude/skills`, or into `$CLAUDE_CONFIG_DIR/skills` when that variable is set. It also removes leftover `spec_*` folders from the old shortcut names. Run it again to update.

Claude Code normally picks up new skills in the running session. If `/spec` is not listed, run `/reload-skills` or start a new session.

## Install on your claude.ai account (cloud and Cowork)

Claude Code **cloud** sessions and Cowork do **not** read `~/.claude/skills` on your computer. They load the plugin you enable on your [claude.ai account](https://claude.ai/plugins) at session start. Updating the copy on this machine does not change cloud.

From a checkout of this repo, build an upload bundle:

```bash
./scripts/package-claude-account-skill.sh
```

The current Spec item on the account is a skill. A plugin zip cannot replace a skill. Open Spec, choose **Delete**, then on [Plugins](https://claude.ai/plugins) use **Add**, then **Upload plugin**, and choose `dist-claude-upload/spec-plugin.zip`. Leave Spec enabled. Start a new cloud session when the upload finishes. Later updates can use **Upload new version** on that plugin.

Account uploads accept only standard skill frontmatter. The packager drops `disable-model-invocation` for you. The zip holds `/spec` and the short commands, including `/spec-create`. Those short names work in cloud and Cowork. Claude may also list a longer name such as `/spec:spec-create`.

## Install in a project

Do this to share the skill with a team, or to load it in cloud sessions **for that repository only** without using your claude.ai account:

```bash
./scripts/update-user-spec-skill.sh --skills-dir /path/to/project/.claude/skills
```

Commit the result in that project. When the same skill exists in both places, Claude Code runs the personal copy, so update both together.

## Invoke

Put the command at the start of the message: `/spec`, `/spec create …`, or a shortcut such as `/spec-create`. Local copies set `disable-model-invocation: true`, so Claude does not start them on its own. Packed account copies drop that field.

## Capabilities

| Capability | In Claude Code |
| ---------- | -------------- |
| Asking questions | AskUserQuestion |
| Fresh agents to read, build and review | Subagents |
| Cloud agent | Claude Code cloud session. Enable the account plugin, or commit the skill under the project’s `.claude/skills/` |

There is no plugin marketplace entry for Claude Code yet.

## Linear

Connect the Linear MCP server in Claude Code before using the Linear sync. A cloud session needs its own Linear connection.
