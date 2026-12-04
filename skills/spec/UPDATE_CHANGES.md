# Update changes

Ordered hop log for the skill schema integer in [`SCHEMA_VERSION`](./SCHEMA_VERSION).

Each breaking change that alters emitted shape or project-settings shape MUST bump that integer by exactly one and append the matching `N → N+1` hop block in the same change set. Non-breaking guidance tweaks MUST NOT bump the integer and MUST NOT add a hop block.

While `SCHEMA_VERSION` is `1`, this file has no hop blocks yet. Consumers treat a missing folder stamp on an otherwise current-shaped root as baseline **1**.

## Hop block shape

Every hop block MUST use this heading and these five sections (prose specific enough to apply without inventing steps):

```md
## N → N+1

### Detect
What on an active folder or settings marks this hop as still needed.

### Change — specs
What to change on active feature/bugfix folders.

### Change — settings
What to change on project settings (or — when none).

### Human stops
Confirm or manual steps before continue (or —).

### Done when
How to know the hop finished for a target.
```

<!-- Hop blocks append below this comment, oldest first. No blocks while current schema is 1. -->
