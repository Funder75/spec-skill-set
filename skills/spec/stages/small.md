# Small spec

One page, one approval, one session. Read [running.md](../running.md) first. It says when a change is small enough.

## Write the page

1. Read the code that does this today, and find the pattern to copy. See [repo-and-bootstrap.md](../repo-and-bootstrap.md).
2. Collect the questions that matter. Most small changes have none. Everything else becomes an **Assumption** line.
3. Write `spec_docs/<slug>/<slug>.md` from [templates/small.md](../templates/small.md). Each **Done when** line is something anyone can see or try. Name the files that change, and the tests.
4. Run the checker, `scripts/validate` in this skill's folder, on the folder. Fix every error, and every warning in text you wrote.
5. Do the [outsider read](../design-quality.md#outsider-read) on the page, and fix what it finds.

**The page has a hard limit of 400 words.** If the change does not fit, it is not small. See [Grow to full](#grow-to-full). Do not squeeze it with tables or by dropping facts.

## Get one approval

Show the page itself in chat, with any questions and suggested answers. Ask for one "go". With `risky work only`, show it and carry on.

After approval, set `progress: implementing`.

## Build

1. Change the files on the page. Extend what exists. Add a new file only with a reason.
2. Add or change the tests that prove each **Done when** line. For a bug fix, first see the test fail without the fix.
3. Run the project's checks, from **Checks** in the [project settings](../conventions.md). You have three tries. After the third failure, stop, write what failed under **Result**, and tell the user.
4. Do the [code review](implement.md#review). On a small page, its five points read **Files**, **Done when** and **Not included**.
5. Tick each **Done when** line you have seen work. Leave a line that only the user can judge, and say in **Needs you** what to look at.
6. Fill **Result** in two or three sentences: what changed and how it was checked.

## Finish

When every line is ticked, archive the folder as [archive.md](archive.md) describes and send the [final message](../running.md#the-final-message). With `every step`, ask before archiving. When a line waits for the user, send the final message, leave the folder in place, and archive after their OK.

For a linked ticket, update Linear at the same moments as a full spec: [linear-sync/status.md](linear-sync/status.md). A small page has no phases, so it creates no sub-issues.

## Grow to full

Stop as soon as one of the conditions for small no longer holds. Typical signs: a second visible result, a real choice between designs, something on the [Always ask first](../running.md#always-ask-first) list, or a page that will not fit.

1. Say in one sentence why it grew, for example "This also changes how bookings are stored, so it needs the full version."
2. Keep the folder and its slug. Use the page as the start of the design: **What changes** and **Why** become the proposal, each **Done when** line becomes a goal, **Not included** becomes **Out of scope**, and each **Assumption** moves to the main file.
3. Continue with [create-spec.md](create-spec.md) at the questions step. Replace the page with the full main file: remove `size`, and set `progress: design` and `tech: pending`.
4. Ask for one approval of the new design summary. The first approval covered a smaller change. Code already written stays in place until then. Say what it is.
