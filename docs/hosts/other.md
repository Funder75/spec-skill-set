# Any other agent

The skill needs an agent that can read files, edit files, and run a shell command. Everything else has a fallback.

## Install

`~/.agents/skills` is a shared directory that several agents read. OpenAI documents it for Codex:

```bash
./scripts/update-user-spec-skill.sh --host agents
```

For an agent with its own directory, or for one project:

```bash
./scripts/update-user-spec-skill.sh --skills-dir /path/to/skills
```

## Invoke

Use the agent's own form for running a skill:

- **Slash command:** `/spec create …`
- **Codex:** `$spec create …`, or pick it from `/skills`
- **No skill support:** ask the agent to read the file, as below

```text
Read /path/to/skills/spec/SKILL.md and follow it. Action: create a spec for …
```

When the docs or the agent say `/spec <action>`, use your agent's form with the same action.

## Things to know

- **Implicit runs.** The skills set `disable-model-invocation: true`. An agent that ignores that field may start the skill on its own. Codex uses its own setting for this, `allow_implicit_invocation`, and this repo does not ship that file.
- **No question tool.** Closed questions come as a lettered list. Reply with the letter.
- **No subagents.** For a plan with several phases, the skill offers a phase brief to paste into a new session. That session stops at `Reviewing`. Go back to the first session and say continue, and it reviews the work. You can also choose to stay in one session.
- **Remote runs.** A cloud machine usually lacks your user-level skills. Commit the skill into the project, or use a brief that stands alone.
