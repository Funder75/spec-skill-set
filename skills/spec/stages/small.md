# Small spec

One page, one session. Read [running.md](../running.md) first. It says when a change is small enough.

## Write the page

1. Read the code that does this today, and find the pattern to copy. See [repo-and-bootstrap.md](../repo-and-bootstrap.md).
2. Ask the questions that matter, and how far to go. Most small changes have no other question, so put this one in the same message as the page. Everything else goes on the **Decided for you** line.
3. Write `spec_docs/<slug>/<slug>.md` from [templates/small.md](../templates/small.md). The [example](../examples/desk-photo/desk-photo.md) shows the tone. Each **Done when** line is something anyone can see or try. When it came from `backlog.md`, delete it there.
4. Run the checker, `scripts/validate` in this skill's folder, on the folder. Fix every error, and every warning in text you wrote.
5. Do the [outsider read](../design-quality.md#outsider-read) on the page, and fix what it finds.

**The page has a hard limit of 400 words.** If the change does not fit, it is not small. See [Grow](#grow). Do not squeeze it with tables or by dropping facts.

## Show it once

Show the page itself in chat and ask for one "go". It covers the design and the plan. With `all the way`, carry on without showing it.

Then set `progress: implementing`.

## Build

1. Change the files on the page. Extend what exists. Add a new file only with a reason.
2. Add or change the tests that prove each **Done when** line. For a bug fix, first see the test fail without the fix.
3. Run the project's checks, from **Checks** in the [project settings](../conventions.md). You have three tries. After the third failure, stop, write what failed under **Result**, and tell the user.
4. Do the [code review](implement.md#review), with the page in place of the technical spec.
5. Tick each **Done when** line you have seen work. Leave a line that only the user can judge, and say in **Needs you** what to look at.
6. Fill **Result** in two or three sentences: what changed and how it was checked.

## Finish

When every line is ticked, go to [archive.md](archive.md). When a line waits for the user, send the final message, leave the folder in place, and archive after their OK.

For a linked ticket, update Linear at the same moments as a larger spec: [linear-sync/status.md](linear-sync/status.md). A small page creates no sub-issues.

## Grow

Stop as soon as a condition for small no longer holds: a second visible result, a real choice between designs, something on the [Always ask first](../running.md#always-ask-first) list, or a page that will not fit.

1. Say in one sentence why it grew, for example "This also changes how bookings are stored, so it needs a design."
2. Keep the folder. The page is the start of the design, because both use the same headings. Move **What changes**, **Why**, **Done when** and **Not included** to `<slug>.design.md` and add labels, such as `(G1)`. In a bug fix, **Done when** becomes **What should happen**.
3. Turn `<slug>.md` into the main file: a new `size`, `tech: pending`, `approved: no`, `progress: design`, and **Decided for you** as a list.
4. Continue with [create-spec.md](create-spec.md) at the interview. An earlier approval covered a smaller change, so it no longer counts. Code already written stays in place. Say what it is.
