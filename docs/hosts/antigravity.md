# Google Antigravity

**Status:** not yet tested by us. The paths below come from Google's [customization paths page](https://antigravity.google/docs/customization-discovery/). Please [open an issue](https://github.com/Funder75/spec-skill-set/issues) if your version differs.

## Install for yourself

From a checkout of this repo:

```bash
./scripts/update-user-spec-skill.sh --host antigravity
```

This copies `skills/spec` and the `spec-*` peers into `~/.gemini/config/skills`. Antigravity also reads the shared `~/.agents/skills` at lower priority, so use one or the other.

## Install in a project

```bash
./scripts/update-user-spec-skill.sh --skills-dir /path/to/project/.agents/skills
```

## Invoke

Try `/spec help` first. If your version does not list it, ask in chat:

```text
Use the spec skill and run: help
```

We have not confirmed that Antigravity honours `disable-model-invocation`. If it does not, the agent may offer the skill when you did not ask for it.

## Capabilities

The skill checks which tools the session has. Without a question tool it asks with a lettered list. Without subagents it offers a new session per phase, and reviews in the current one. See [`skills/spec/SKILL.md`](../../skills/spec/SKILL.md) › Host capabilities.
