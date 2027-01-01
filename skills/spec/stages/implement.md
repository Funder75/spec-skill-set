# Build

Builds the phases in the main file, one after another, until the spec is finished or needs the user. Read [running.md](../running.md) first. For a small page, use [small.md](small.md).

**What you may write:** code and tests, and in the main file the status, check results, **Result** lines, assumptions, and the sections for changes and questions. Change the design or the technical spec only as [spec-docs.md](../spec-docs.md) › Status allows.

## Before you start

- An epic is not built. See [stage-detection.md](../stage-detection.md) › Epics.
- The main file has phases, and `<slug>.tech.md` exists. If one is missing, do that step first.
- The design is approved, or the setting is `risky work only`.
- Read the phases table, the phase you will build, and what it lists under **Read first**. Read the design only when one of those points to it.

When the first phase starts, set `progress: implementing`.

## Pick the phase

1. A phase that is `Started` or `Reviewing` comes first. If an earlier session left it, compare the working files with the phase before you continue.
2. Otherwise take the first `Not started` phase whose **Depends on** is met:

   | The phase it depends on is | Plain number, `1` | `1 (after your OK)` |
   | -------------------------- | ----------------- | ------------------- |
   | `Done` or `Deferred` | met | met |
   | `Waiting for you` | met | not met |
   | anything else | not met | not met |

3. Skip a phase while a `before:` item under **Needs you** has no answer, or an open question stops it. Ask about those together when nothing else can be built.
4. A `Blocked` phase stays parked until the user names it. Other phases go on.
5. Phases that can be done together may be built as one unit. The unit has the highest difficulty of its phases, and needs the user if one of them does.

Only one unit is `Started` or `Reviewing` at a time. Never build two in parallel.

When you start a phase while another one is `Waiting for you`, add its number to **Work done while waiting for you** under that other phase's **Result**. Do this every time. It shows what to redo if the user says no.

## Build the phase

Set the status to `Started` and say in one line what you are building. Then:

1. **Check the files.** For Medium and High difficulty, confirm that every path and symbol on the **File** lines exists, unless it is marked new. When one has moved, correct the technical spec and go on. When the reason is unclear, the phase is `Blocked`.
2. **For High difficulty,** first work out how you will handle the one thing that makes it hard. Read every caller of what you change.
3. **Make the smallest correct change.** Extend what is there. A new file needs a reason. Do not build a second version of something that exists nearby. Do nothing from a later phase, and nothing listed as out of scope.
4. **Write the tests** that the checks name. For a bug fix, run the test that proves the fix before you fix anything, and see it fail.
5. **Ask before** anything on the [Always ask first](../running.md#always-ask-first) list that has no recorded yes.
6. **Run every check.** Tick it and write the result beside it: pass or fail, and a path or a short quote as proof. For a bug fix, write that the test failed before and passes now. Never tick a check you did not see pass. Leave a check that only the user can judge.
7. **Note other findings** under **Left for later**. Do not fix them in this phase.
8. Set the status to `Reviewing`, and run the checker, `scripts/validate` in this skill's folder. Fix every error.

**When a check fails,** fix it and run it again, up to three runs in all. If it still fails, set `Blocked` and fill **Stopped because** with the date, the failing command and a short error. Then go on with a phase that does not depend on it.

**When you leave the plan,** write it under **Changed from the plan**, including any file that no **File** line names.

**Secrets.** Write only their names, in code comments, results and tickets alike. Shorten logs to the error.

## Review

One review after each phase, before it counts as done. Use one fresh agent when the host has them. It gets the phase, the technical spec sections it lists, the changed files and the results. It looks at five points and gives pass or fail for each:

- **Files.** The changed files match the **File** lines, or the difference is explained.
- **Rules.** Each technical rule in this phase holds.
- **Out of scope.** Nothing from the design's **Out of scope** was built.
- **Tests.** The tests would fail if the behaviour broke. An empty test, or one that is always true, fails this point.
- **Results.** Every ticked check has proof. Run the cheapest one again.

**Pass:** the phase is `Done`. When **Needs you** says `after:`, it is `Waiting for you` instead. Set **Work done while waiting for you** to empty at that moment.

**Fail:** the builder fixes the findings once, runs the checks again, and the same reviewer looks at those findings only. If one remains, the phase is `Blocked`.

Then go straight to the next phase. Do not ask whether to continue. With `every step`, show the result of the phase and wait.

## One phase at a time, with fresh eyes

- **One unit left:** build it in this session.
- **Several units left:** give each one to a fresh agent, one after another. Each gets a [brief](#the-brief). You keep the overview, run the reviews and update the user.
- **No agents available on this host:** build the units in this session, one by one. Read the phase and its sections from disk again before each. Do the review yourself, from the files and not from memory: write a result for each of the five points, and note "reviewed in the same session" under the result. When the session has become too long to work well, offer once to print the brief for a new session.

**A session that was started with a brief** builds that one unit, sets `Reviewing`, and tells the user to say "continue" in the first session. It does not review its own work or start the next unit.

### The brief

Write it in chat, never as a file. Point to the main file and the technical spec, with line numbers when you know them. Do not copy their text.

- spec folder, phase number and name
- what it delivers, and the links under **Read first**
- where its **Goal** and **Checks** are in the main file
- difficulty and **Needs you**, with the answers already given
- up to eight short reminders: rules that are easy to miss, and what earlier phases changed
- "Stop after this phase. Set the status to Reviewing and fill in the results."

**For a cloud machine,** add: whether the checks can run there, the names of secrets it needs, and whether this skill is installed there. Without the skill, the brief must explain the last line itself. Work from another checkout or branch must be brought back before a phase that depends on it starts. Ask the user to do that.

## When the user's OK is needed

Go on with everything that does not need it. When nothing else is left, ask about all waiting phases in one message: what to look at, where, and what to expect. Add the agent's own findings for those phases. Use the [final message](../running.md#the-final-message).

- **OK:** tick the check, write who approved it and when as its result, and set the phase to `Done`. One "ok" can cover all of them. "Continue" alone is not an OK.
- **Not OK:** see below.

### When the user says no

1. Read **Work done while waiting for you** under that phase before you change anything.
2. Set the phase to `Started`. Untick what the user rejected, and add "redo, rejected on <date>" to its result.
3. Set every phase on that list back to `Not started`, unless it is `Deferred`. Untick its checks and mark the results as out of date. Keep the old text.
4. Tell the user which phases are open again. Fix the rejected one first, then check and review the others again.

Use the list, not a guess from the phase numbers. If the line is missing, ask.

## Dropping a phase

Only the user can set a phase to `Deferred`. Write what was dropped and why under **Left for later**.

## Linear

When the spec has a ticket, mirror each change of `progress` or phase status: [linear-sync/status.md](linear-sync/status.md). If a phase has no sub-issue yet, create it before the phase starts: [linear-sync/tracker-phases.md](linear-sync/tracker-phases.md). If Linear is not available, say so once and go on.

## Next

When every phase is `Done` or `Deferred`, go to [archive.md](archive.md).
