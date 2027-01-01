# Generic tracker support: technical spec

What people get is in the [design](./generic-tracker-support.design.md).

## Approach

The sync rules stay in one place and name seven actions instead of Linear tool calls. The tracker named under **Work items** in the project settings picks one adapter file, and that file maps each action to a tool call. The Linear adapter takes over the calls that are in the rules today, so nothing changes for a Linear team.

The header fields that link a spec to its item get neutral names. That changes the folder format, so the update stage gets a step from version 4 to 5.

## Part 1 (neutral sync rules)

Decides what to write and when. It names no tool.

**Files:**

- `skills/spec/stages/linear-sync.md`: move to `tracker-sync.md`, with a new "Actions" section
- `skills/spec/stages/linear-sync/status.md`: move to `tracker-sync/`, and name actions
- `skills/spec/stages/linear-sync/link-document.md`: move to `tracker-sync/`, and name actions
- `skills/spec/stages/linear-sync/tracker-phases.md`: move to `tracker-sync/`, and name actions
- `skills/spec/SKILL.md` › What the user asked for: send "sync with tracker" and the Linear wordings to the same stage

- The seven actions are: read item, create item, change status, add comment, set parent, set blocker, add or remove label.
- A sync step names an action. It never names a Linear or Azure DevOps tool.
- When the tracker cannot do an action, or a setting is missing, the skill warns once and skips it.
- **Work items** names `Linear`, `Azure DevOps` or `None`. Any other value warns once and writes nothing.
- The files move in one change, together with every link to them. No old file stays behind.
- Linear sync, the one-way rule, and the check before closing a ticket keep working as today.

## Part 2 (tracker adapters)

Maps the actions to tool calls, one file per tracker. It never decides when to write.

**Files:**

- `skills/spec/stages/tracker-sync/adapter-linear.md` (new, because each tracker has its own file): calls and fields
- `skills/spec/stages/tracker-sync/adapter-azure-devops.md` (new, because each tracker has its own file): calls, fields and gaps

- Each file lists the statuses, labels and fields the skill needs.
- The Azure DevOps file needs: project, item type for specs, item type for phases, area path, status map and label map.
- On Azure DevOps, set blocker warns once and skips. Do not add links that cannot be removed, and do not look for a way around it.
- The name of the parent link type is confirmed in the test run.

### Calls

| Action | Linear | Azure DevOps |
| ------ | ------ | ------------ |
| Read item | `get_issue` | `getWorkItemById` |
| Create item | `save_issue`, with `parentId` or `project` | `createWorkItem`, with project and type |
| Change status | `save_issue`, `state` | `updateWorkItemState` |
| Add comment | `save_comment` | `addWorkItemComment` |
| Set parent | `parentId` or `project` | `createLink`, parent link type |
| Set blocker | `blockedBy` on the waiting issue | Not possible |
| Add or remove label | `addLabels`, `removeLabels` | `updateWorkItem`, tags field |

## Part 3 (project settings)

Proposes and records the settings. It makes no tracker call.

**Files:**

- `skills/spec/stages/fill-conventions.md` › 1. Look: propose the tracker, and a paragraph for Azure DevOps beside the one for Linear
- `skills/spec/stages/fill-conventions.md` › 2. Ask once: show only what the chosen tracker needs
- `skills/spec/templates/spec-docs-readme.md` › Work items: one block per tracker

- The Linear block keeps the field names it has today.
- The status map covers the spec and its phases, including `Removed`. The label map covers `yes` and `no` under **Needs you**.

## Part 4 (field names)

Owns the new field names and the update step. The sync rules only use them.

**Files:**

- `skills/spec/templates/root.md`: header
- `skills/spec/templates/small.md`: header
- `skills/spec/templates/epic.md`: header
- `skills/spec/UPDATE_CHANGES.md`: new step `## 4 → 5`
- `skills/spec/SCHEMA_VERSION`: from 4 to 5
- `skills/spec/scripts/validate` › `check_quiet_design`: forbid the new names in a design
- `skills/spec/scripts/validate` › `check_tracker_keys`: new function that reports old names
- `skills/spec/old-folders.md` › Old and new names: add the fields

**Also update these callers:** `skills/spec/stages/epic.md`; `skills/spec/stages/small.md`; `skills/spec/stages/create-spec.md`; `skills/spec/repo-and-bootstrap.md` › Work items

- After this part, nothing writes `work_item`, `linear_project` or `linear_project_url`.
- The update step renames each field, keeps its value, and sets the version to 5. It changes no other setting.
- The update stage itself does not change. It already skips archived folders.
- The checker reports an old name in an active folder and names the new one.
- The version and the update step land in the same change, or `scripts/check-schema-version.sh` fails.

### Header fields

| Field | Value | Replaces |
| ----- | ----- | -------- |
| `tracker_spec_id` | id, `n/a` or `pending` | `work_item` |
| `tracker_spec_url` | address or `n/a` | Same name as today |
| `tracker_project` (epics) | id, `n/a` or `pending` | `linear_project` |
| `tracker_project_url` (epics) | address or `n/a` | `linear_project_url` |

## Part 5 (command and product text)

Renames the shortcut and the product text. It changes no rule.

**Files:**

- `skills/spec-tracker-sync/SKILL.md` (new, because the folder name is the command): replaces the old shortcut
- `skills/spec-linear-sync/SKILL.md`: remove
- `README.md` › Linear: say "tracker", and list both trackers

- The old command goes in the same change as the new one arrives.
- `scripts/update-user-spec-skill.sh` needs no change, because it finds the shortcuts by itself.

## Risks

- **The folder format changes.** Every active folder needs the update step. The version check in CI catches a missing step.
- **Linear sync breaks without anyone noticing.** No test covers it. Compare the calls in the Linear adapter with those in the rules today.
- **The test run writes to a real project.** A person approves it first, and looks at the result in Azure DevOps.
