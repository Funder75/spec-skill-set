# Cursor

Requires Cursor 2.5+.

## Install the plugin

In a new Agent chat, type the full command (it often does not appear in autocomplete):

```text
/add-plugin spec-skill-set@https://github.com/Funder75/spec-skill-set
```

Open Customize and confirm the Spec plugin and the `spec` skill are listed. `.cursor-plugin/plugin.json` is the manifest. We intend to publish to the [Cursor Marketplace](https://cursor.com/marketplace) later.

## Update the plugin

GitHub `/add-plugin` installs can stay pinned to the commit from first install. Restart, Update/Reinstall, and running `/add-plugin` again often do **not** pull newer commits (known Cursor limitation).

To run a newer revision until that is fixed: clone or copy this repo into `~/.cursor/plugins/local/spec-skill-set` (a real directory under that folder — a symlink to a checkout elsewhere is rejected), then Developer: Reload Window. Prefer that over relying on the marketplace cache when you need the latest skill.

After we are listed on the official Marketplace, installs from there should pick up reviewed updates on restart or window focus.

## Install as a user-level skill

From a checkout of this repo:

```bash
./scripts/update-user-spec-skill.sh
```

`cursor` is the default host. The script copies `skills/spec` and the `spec-*` peers into `~/.cursor/skills`. It also removes leftover `spec_*` folders from the old shortcut names. It updates two other places when they already exist:

- Agent Store copies under `~/Library/Application Support/Cursor/AgentStores/`
- the Cloud Agent sync folder, `~/.grok/agent-host-daemon/cursor_agent_stores/*/files/skills/`

`~/.cursor/skills` is not uploaded again after Sync Skills for Cloud Agents is turned on; the sync folder is the copy Cloud Agents read. Start a new Cloud Agent after the app has been open a couple of minutes.

This does not change a plugin install under `~/.cursor/plugins/`. Reload the window afterward.

## Invoke

Use `/spec` or a shortcut such as `/spec-create`. Saying "spec" does not load it.

## Capabilities

| Capability | In Cursor |
| ---------- | --------- |
| Asking questions | AskQuestion |
| Fresh agents to read, build and review | Task subagents |
| Cloud agent | Cloud Agent |
| Starting from a ticket | Assign or mention `@Cursor` on the issue |

## Linear and Cloud Agents

- **MCP sign-in.** Assigning `@Cursor` in Linear starts a run. It is not Linear MCP sign-in.
- **Kickoff.** Assign the sub-issue of a phase, and have the message invoke `/spec implement`. Assigning the issue, or saying "spec", does not load the skill.
- **Cloud Linear MCP.** Cloud Agents use a separate MCP sign-in from the desktop app, and Linear OAuth there is often unavailable. Treat a Cloud Agent as kickoff-only for tracker writes unless that session clearly has working Linear MCP.
