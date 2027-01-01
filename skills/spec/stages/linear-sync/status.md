# Linear: status

Read [Before writing to Linear](../linear-sync.md#before-writing-to-linear) first. Status goes one way, from the repo to Linear. Change only the one issue whose status changed.

## The spec

When `progress` in the main file changes:

1. Look up the new value in **Tracker Spec Progress → state/label map** in the project settings.
2. Set that state on the issue in `work_item`. Add and remove only the labels the map names.
3. Post a [progress comment](#progress-comment).

## A phase

When the status of a phase changes:

1. Look up the new value in **Tracker Phase status → state map**.
2. Set that state on the sub-issue in the phase's **Tracker phase** cell.
3. Post a progress comment.
4. Update the links between sub-issues: [tracker-phases.md](tracker-phases.md) › What waits for what. Do this even when the map is missing.

**Phases that share one sub-issue** show the status that is least far along: `Not started`, `Started`, `Reviewing`, `Waiting for you`, `Done`. If one is `Blocked`, show `Blocked`. Ignore `Deferred`, unless all of them are.

Do not ask the user to confirm these changes.

## Progress comment

Only when a status really changed. Always post a new comment, and never edit an old one:

```text
**Spec progress**

Phase 2, "Reminder emails", is done. Phase 3 has started.
```

## Before closing the ticket

When a spec is archived, look at every sub-issue it has:

- **All are done or deferred:** set the state for `archived` and post a progress comment.
- **One is still open:** ask before closing the spec's issue, and name the open one.
