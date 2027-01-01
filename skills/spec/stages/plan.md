# Plan the work

Adds the phases to the main file, `<slug>.md`. Read [design-quality.md](../design-quality.md) and [writing-style.md](../writing-style.md) first.

## Before you start

- `<slug>.tech.md` exists. If not, write it first with [tech-specs.md](tech-specs.md).
- An epic has no plan. See [stage-detection.md](../stage-detection.md) › Epics.
- If the main file already has phases, change only what needs changing. Keep every status, result and tracker number. Ask before replacing a plan whose work has started.

## Decide the phases

Choose the phases yourself, without asking for approval of the list.

1. **Use as few phases as possible.** [design-quality.md](../design-quality.md) › Phases says when to split. Most specs need one to three. More than five needs a one-line reason under the table.
2. **Group the parts** of the technical spec. Small or connected parts go in one phase. What several parts use is built with the first phase that needs it.
3. **Rate the difficulty** of each phase: [design-quality.md](../design-quality.md) › Difficulty.
4. **Fill "Needs you"** for each phase: [design-quality.md](../design-quality.md) › Needs you. Every risk in the technical spec ends up here.
5. **Put work that waits for the user last**, when the order allows it.

## Write

Add the phases section from [templates/root.md](../templates/root.md) to the main file. Keep everything above it.

- **One phase:** leave out the **Depends on** and **Can be done together with** columns. No linked ticket: leave out **Tracker phase** too.
- **Delivers** names whole goals and parts. Together, the phases deliver every goal and every part.
- **Read first** links to the parts this phase needs, or once to the whole technical spec when it has no parts.
- **Checks** is one list. Write each check once. The builder fills in the result beside it.
  - Start with what a user can see, following the journeys. For a bug fix, each item in the three behaviour lists has a check. Mark the one that fails without the fix with "(proves the fix)".
  - **How** names a test or a command. Code that runs needs a real test, and the check names it. Looking is enough only for text and layout.
  - The last check is the project's own: the commands under **Checks** in the [project settings](../conventions.md) for this difficulty, or the **All** row.
  - When the project documents changes, add a check for that too, in the phase that makes the change.
- Do not list files. The **File** lines in the technical spec do that.

## Ask what you already know you will need

Look through **Needs you** for `before:` and `ask me before:` items that have no answer yet. Ask them now in one message, with suggested answers, as [running.md](../running.md) describes. Write each answer next to the item: `(answered: …)`. Write the name of a secret, never its value.

Do not wait when another phase can start without the answers. Start that one.

## Finish

1. Set `progress: plan`, unless it is already further.
2. Run the checker, `scripts/validate` in this skill's folder, on the folder. Fix every error, and every warning in text you wrote. If it cannot run, say so, and compare by hand: every goal and part is delivered, every check has a **How**.
3. Do the [builder read](../design-quality.md#builder-read) on the plan together with the technical spec.
4. When the ticket is linked, update its status and create the sub-issues: [linear-sync/status.md](linear-sync/status.md), [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md).
5. Carry on with [implement.md](implement.md). With `every step`, show the list of phases and wait for an OK first.
