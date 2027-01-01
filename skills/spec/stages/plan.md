# Plan the work

Adds the checks, and for a large spec the phases, to the main file. Read [design-quality.md](../design-quality.md) and [writing-style.md](../writing-style.md) first.

## Before you start

- `<slug>.tech.md` exists. If not, write it first with [tech-specs.md](tech-specs.md).
- An epic has no plan. See [stage-detection.md](../stage-detection.md) › Epics.
- If there is a plan already, change only what needs changing. Keep every status, result and tracker number. Ask before replacing a plan whose work has started.

## Medium or large?

**Medium:** one session can build it all. Write one `## Checks` list and no phases. Each result of the design stands at the end of at least one check, such as `(G1)`. Add `## Details for the agent` only when something is not clear from the technical spec.

**Large:** split the work into phases.

1. **Use as few as possible.** [design-quality.md](../design-quality.md) › Phases says when to split. Most specs need two or three.
2. **Number them in the order they are built.** Put work that waits for the user last, when the order allows it.
3. **Fill "Needs you"** for each: [design-quality.md](../design-quality.md) › Needs you.
4. **Add a column only when it is used.** Without **Depends on**, each phase builds on the ones above it.

If one phase is enough, the spec is medium. Change `size`. Choose all this yourself, without asking for approval of the list.

## Write

Use [templates/root.md](../templates/root.md), and look at the examples: [large](../examples/booking-reminders/booking-reminders.md) and [medium](../examples/double-booking/double-booking.md).

- **First lines of a phase:** what exists when it is done, and what it leaves alone.
- **Delivers:** one plain sentence per item, with the label at the end. Together the phases deliver every result and every part.
- **Checks:** one line each, with **Check by:** a test, a command, or what to look at. The result is added to the same line later.
  - Start with what a user can see. Code that runs needs a real test, named in the check. Looking is enough only for text and layout.
  - Group checks that would be nearly the same. One per step is not needed.
  - A bug fix marks the check that fails without the fix with "(proves the fix)".
  - The last check is the project's own, from **Checks** in the [project settings](../conventions.md): the **All** row, and also the **Extra care** row for work that needs it. When the project documents changes, add a check for that too.
- **Details for the agent:** links into the technical spec, tests to write, and the order when it is not obvious. **Extra care** with a reason, only for work that needs it ([design-quality.md](../design-quality.md) › Extra care).
- Do not list files. The technical spec does that.

Almost every `before:` item was answered in the interview. Write the answer next to it: `(answered: …)`. Ask about new ones now, in one message. Write the name of a secret, never its value.

## Finish

1. Set `progress: plan`, unless it is already further, and update the top of the main file.
2. Run the checker, `scripts/validate` in this skill's folder, on the folder. Fix every error, and every warning in text you wrote. If it cannot run, say so, and compare by hand: every result and part is covered, every check says how.
3. Do the [builder read](../design-quality.md#builder-read) on the plan together with the technical spec.
4. When the ticket is linked, update its status and, for phases, create the sub-issues: [linear-sync/status.md](linear-sync/status.md), [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md).
5. **All the way:** carry on with [implement.md](implement.md). **Otherwise** show the plan and ask to start: what is built in which order, how it is checked, when the user is needed, and what was decided for them.
