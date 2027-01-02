# Short commands in Claude cloud

**What changes:** A Claude cloud session accepts `/spec-create` and the other short commands, as this computer already does.
**Why:** That cloud session currently has only `/spec`, so `/spec-create` is refused as not installed.

## What happens now

- When you type `/spec-create` in a Claude cloud session, the session says it is not installed and uses `/spec` instead.
- The other short commands are missing in cloud as well.

## What should happen

- [ ] When you type `/spec-create` in a new Claude cloud session, it starts creating a spec (G1).
  - The session no longer says that `/spec-create` is not installed.
- [ ] The other short commands work the same way (G2).
  - They are `/spec-create-epic`, `/spec-explore`, `/spec-next`, `/spec-promote`, `/spec-implement`, `/spec-auto-continue`, `/spec-audit`, `/spec-archive`, `/spec-update`, `/spec-bootstrap`, `/spec-fill-conventions` and `/spec-linear-sync`.
- [ ] `/spec` still works in that session (G3).
- [ ] The Claude install notes say how to put the short commands on the Claude account (G4).

## What must stay the same

- Claude on this computer still has the same short commands.
- Each short command still does the same work as today.
- You still type the short names, such as `/spec-create`.

## Cause

The upload for the Claude account packed only `/spec`. The short commands live beside it in this project, and they were left out of that upload. Cloud sessions only load what is on the Claude account.

## How we check it

A check builds the file you upload and looks for `/spec` and every short command. Today that file has only `/spec`. After the fix it has all of them. Then the Spec package on the Claude account is replaced, and a new cloud session is asked for `/spec-create`.

## Choices made

- **One package with every short command.** Cloud already uses the Spec package on your account, so replacing it keeps one place to update. Rejected: uploading each short command on its own.
- **Keep the short names you type today.** You asked to keep `/spec-create` and the others. Rejected: requiring a longer name such as `/spec:spec-create`.

## Not included

- Changing what each short command does.
- Publishing the package to a marketplace.
- Using the copy on this computer as the source for cloud sessions.

## Worth knowing

- A cloud session that is already open keeps the old set until you start a new one.
- Claude may also list a longer name for a short command. The short name should still work.
