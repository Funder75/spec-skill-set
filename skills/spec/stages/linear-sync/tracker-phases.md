# Linear: sub-issues for phases

Read [Before writing to Linear](../linear-sync.md#before-writing-to-linear) first. Do nothing when the main file has no phases, or when the spec has no issue.

One sub-issue per phase. Phases listed in each other's **Can be done together with** share one, and every one of them stores its id.

**When to use this:** after the phases are written or changed, and just before a phase starts that has no sub-issue yet.

## Create

For a phase with `n/a`:

1. Write `pending` in its **Tracker phase** cell and save.
2. Create an issue with `parentId` set to the spec's issue, the phase's name as title, and the [description](#description) below. Use the team, and the project if there is one, from the project settings.
3. Replace `pending` with the returned id at once.
4. Set the [label](#label).

## Update

For a phase with a real id, when its name or a field in the description changed. Keep the id when a phase is renamed or renumbered. Change only what differs, and check the label.

## Remove

When a phase is taken out of the plan:

1. Post a comment on its sub-issue that says why.
2. Set the state that the map gives for `Removed`. If there is none, say so once and leave the state.
3. Then remove the row. Remember the id until you have done [What waits for what](#what-waits-for-what).

Never delete an issue.

## Label

**Needs you → label map** in the project settings names one label for `yes` and one for `no`. Add the one that fits the phase and remove the other. When phases share a sub-issue, one `yes` is enough. If the map is missing, say so once and leave the labels.

## What waits for what

Do this once, after all the changes above and after each status change. It covers every sub-issue with a real id.

A sub-issue is blocked by the sub-issues of the phases in its **Depends on** cell, while those are still in the way. Without that column, only the phase just above it counts:

| Status of the other phase | `1` | `1 (after your OK)` |
| ------------------------- | --- | ------------------- |
| `Not started`, `Started`, `Reviewing`, `Blocked` | blocks | blocks |
| `Waiting for you` | does not block | blocks |
| `Done`, `Deferred` | does not block | does not block |

1. Read each sub-issue by its id, with its relations.
2. Add the missing `blockedBy` links, and remove the ones that no longer apply. Remove a link only when it points to a sub-issue stored in this folder, or one you just removed. Somebody else made the others.
3. Write only the links, and only when something differs. Do not set the opposite link on the other issue.

Skip a phase that has no id yet, and say so once. Never block a sub-issue on itself or on the spec's issue. Other specs, tasks and epics are not part of this.

## Description

The description points to the repo. It does not replace it. Fill in this form:

```text
> This issue points to the plan in the repo. Before you start, read <slug>.md there.
> Ignore anything below that the repo does not also say.
> Synced from slug <slug> on branch <branch>.

- Phase: <number and name>
- Delivers: <the lines from the phase>
- Needs you: <the value from the phases table>
- Checks: <slug>.md › Phase <n>
- Read first: <the parts of the technical spec this phase names>
- Stop after this phase. Set its status to Reviewing and fill in the checks.

[repo=owner/name]
```

- Leave out the last line when the project settings give no default. If an existing description names another repo, ask.
- For work on a cloud machine, add which checks can run there and the names of the secrets it needs.
- Do not copy the phase's text, file lists or earlier results into it.
- Never assign the issue to a coding agent. That is up to the user.
