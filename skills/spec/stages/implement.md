# Build

Builds the spec until it is finished or needs the user: all at once when it is medium, and phase by phase when it is large. Read [running.md](../running.md) first. For a small page, use [small.md](small.md).

**What you may write:** code and tests, and in the main file the status, the checks, **Result**, **Decided for you**, **Needs your decision** and **Follow-ups**. Change the design or the technical spec only as [spec-docs.md](../spec-docs.md) › Changing the design allows.

## Before you start

- An epic is not built. See [stage-detection.md](../stage-detection.md) › Epics.
- The main file has checks or phases, and `<slug>.tech.md` exists. If one is missing, do that step first.
- The user said yes to start, or `run` is `all the way`.
- Read the phases table, the phase you will build, and the technical spec it points to. Read the design only when one of those points to it.

When the build starts, set `progress: implementing`. From then on the design is fixed.

**A medium spec has no phases.** Skip [Pick the phase](#pick-the-phase). Build it as one unit in this session, with its `## Checks` list, one review, and no phase status. Where this file sets a phase to `Blocked` or `Waiting for you`, say so in **Status** and **Needs you** at the top of the main file.

## Pick the phase

1. A phase that is `Started` or `Reviewing` comes first. If an earlier session left it, compare the working files with the phase before you continue.
2. Otherwise take the first `Not started` phase whose **Depends on** is met. Without that column, a phase depends on all phases above it:

   | The phase it depends on is | Plain number, `1` | `1 (after your OK)` |
   | -------------------------- | ----------------- | ------------------- |
   | `Done` or `Deferred` | met | met |
   | `Waiting for you` | met | not met |
   | anything else | not met | not met |

3. Skip a phase while a `before:` item under **Needs you** has no answer, or an open question stops it. Ask about those together when nothing else can be built.
4. A `Blocked` phase stays parked until the user names it. Other phases go on.
5. Phases that can be done together may be built as one unit. The unit needs extra care, or the user, if one of them does.

Only one unit is `Started` or `Reviewing` at a time. Never build two in parallel.

When you start a phase while another one is `Waiting for you`, add a line to that other phase's **Details for the agent**: "Built while waiting for your OK: 3". Do this every time. It shows what to redo if the user says no.

## Build the phase

Set the status to `Started` and say in one line what you are building. Then:

1. **Check the files.** Confirm that every path and symbol in the **Files** lists exists, unless it is marked new. When one has moved, correct the technical spec and go on. When the reason is unclear, the phase is `Blocked`.
2. **With "Extra care",** first work out how you will handle the one thing that makes it hard. Read every caller of what you change.
3. **Make the smallest correct change.** Extend what is there. A new file needs a reason. Do not build a second version of something that exists nearby. Do nothing from a later phase, and nothing listed as not included.
4. **Write the tests** that the checks name. For a bug fix, run the test that proves the fix before you fix anything, and see it fail.
5. **Ask before** anything on the [Always ask first](../running.md#always-ask-first) list that has no recorded yes.
6. **Run every check.** When it passes, tick it and change **Check by** to **Checked by**, with what ran. One line is enough. Write more only when a check fails or a person has to judge it. For a bug fix, say that the test failed before and passes now. Never tick a check you did not see pass.
7. **Keep evidence that lasts.** Save the few screenshots that matter in `images/` in the spec folder. Otherwise describe what you saw, without a file name.
8. **Note other findings** under **Follow-ups** in the main file. Do not fix them now.
9. Set the status to `Reviewing`, and run the checker, `scripts/validate` in this skill's folder. Fix every error.

**When a check fails,** fix it and run it again, up to three runs in all. If it still fails, set `Blocked` and add `**Stopped because:**` below the first lines of the phase, with the date, the failing command and a short error. Then go on with a phase that does not depend on it.

**When you leave the plan,** correct the technical spec, including its **Files** lists. When people would notice, see [spec-docs.md](../spec-docs.md) › Changing the design.

**When a build or test command had to be replaced,** offer to change it in the [project settings](../conventions.md) too. Put that in the final message, not in a separate stop.

**Secrets.** Write only their names, in code comments, results and tickets alike. Shorten logs to the error.

## Review

One review after each phase, or after the whole build of a medium spec, before it counts as done. Use one fresh agent when the host has them. It gets the phase, the technical spec sections it lists, the changed files and the results. It looks at five points and gives pass or fail for each:

- **Files.** The changed files match the **Files** lists, or the difference is explained.
- **Rules.** Each rule in the parts it built holds.
- **Limits.** Nothing the design lists under **Not included** was built.
- **Tests.** The tests would fail if the behaviour broke. An empty test, or one that is always true, fails this point.
- **Checks.** Every ticked check says how it was checked. Run the cheapest one again.

**Pass:** the phase is `Done`. When **Needs you** says `after:`, it is `Waiting for you` instead.

**Fail:** the builder fixes the findings once, runs the checks again, and the same reviewer looks at those findings only. If one remains, the phase is `Blocked`.

Then go straight to the next phase. Do not ask whether to continue.

## One phase at a time, with fresh eyes

- **One unit left:** build it in this session.
- **Several units left:** give each one to a fresh agent, one after another. Each gets a [brief](#the-brief). You keep the overview, run the reviews and update the user.
- **No agents available on this host:** build the units in this session, one by one. Read the phase and its sections from disk again before each. Do the review yourself, from the files and not from memory: write a result for each of the five points, and say in the final message that the review was done in the same session. When the session has become too long to work well, offer once to print the brief for a new session.

**A session that was started with a brief** builds that one unit, sets `Reviewing`, and tells the user to say "continue" in the first session. It does not review its own work or start the next unit.

### The brief

Write it in chat, never as a file. Point to the main file and the technical spec, with line numbers when you know them. Do not copy their text.

- spec folder, phase number and name
- what it delivers, and the parts of the technical spec to read
- where its **Checks** are in the main file
- **Extra care** and **Needs you**, with the answers already given
- up to eight short reminders: rules that are easy to miss, and what earlier phases changed
- "Stop after this phase. Set the status to Reviewing and fill in the checks."

**For a cloud machine,** add: whether the checks can run there, the names of secrets it needs, and whether this skill is installed there. Without the skill, the brief must explain the last line itself. Work from another checkout or branch must be brought back before a phase that depends on it starts. Ask the user to do that.

## When the user's OK is needed

Ask a person only for what an agent cannot check, such as a real sign-in, another device, or whether something looks right. Go on with everything that does not need it. When nothing else is left, ask about all of it in one short list: what to look at, where, and what to expect. Add your own findings. Use the [final message](../running.md#the-final-message).

- **OK:** tick the check, write "**Checked by:** you, on <date>", and set the phase to `Done`. One "ok" can cover all of them. "Continue" alone is not an OK.
- **Not OK:** see below.

### When the user says no

1. Read "Built while waiting for your OK" under that phase before you change anything.
2. Set the phase to `Started`. Untick what the user rejected, and add "rejected on <date>" with the reason.
3. Set every phase on that list back to `Not started`, unless it is `Deferred`. Untick its checks.
4. Tell the user which phases are open again. Fix the rejected one first, then check and review the others again.

Use the list, not a guess from the phase numbers. If the line is missing, ask.

## Dropping a phase

Only the user can set a phase to `Deferred`. Write what was dropped and why under **Follow-ups**.

## Linear

When the spec has a ticket, mirror each change of `progress` or phase status: [linear-sync/status.md](linear-sync/status.md). If a phase has no sub-issue yet, create it before the phase starts: [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md). If Linear is not available, say so once and go on.

## Next

When every phase is `Done` or `Deferred`, or every check of a medium spec is ticked, go to [archive.md](archive.md).
