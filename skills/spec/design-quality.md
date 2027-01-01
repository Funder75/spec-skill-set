# Quality of designs and plans

Two fresh reads, and the rules for phases and checks. Do not copy this file into a spec folder.

## Outsider read

**When:** after writing a design, a small page or an epic, and again when the result at the top of the main file is written. Always before the user sees it.

**Who:** one fresh agent that gets only the document, or only the main file from its title down to **Decided for you**, and no other context. Give it this task:

> You have never seen this project or this workflow. Read this document once. List every word, name or sentence you would have to ask someone about, and quote it. Then say in two sentences what the user will get, and why. Do not suggest features.

**Then:** the writer fixes every item on the list, by using a plain word, by explaining it in the same sentence, or by cutting it. If the two-sentence summary is wrong, the opening lines are unclear: rewrite them. One round is enough. Do not show the list to the user.

**Without agents on this host:** do it yourself. Read the file from disk, line by line, as someone who knows only what the page says. Write the list down before you fix anything.

## Builder read

**When:** after the technical spec, and again after the plan.

**Who:** one fresh agent, read-only, with the written documents and access to the code. Give it this task:

> You will build this and cannot ask anyone. List what you would have to guess: a missing value, rule, error case or file, a caller nobody mentions, or two places that disagree.

**Then:** handle each item in one of three ways.

- **The answer is known** from the design or the code. Write it into the document.
- **Users would not notice, or it is easy to undo.** Choose, and write it under **Decided for you**.
- **It matters.** Ask the user, as [running.md](running.md) › Questions along the way describes.

**Without agents on this host:** re-read the documents from disk yourself, with the same task.

Neither read replaces the code review after each phase.

## Phases

**Use as few as possible.** A phase is one result you can review. Each extra one costs a full round of loading the context again.

Split only when a phase would:

- take more than one session
- cover areas that have nothing to do with each other
- have no point in the middle where the checks pass
- mix work that must wait for the user with work that need not

Do not split by file or by layer, because there are several steps, or to have one phase per part. Shared code is never a phase of its own.

| Instead of | Better |
| ---------- | ------ |
| Phase 1 database, phase 2 API, phase 3 screen, always shipped together | One phase: people can create a booking |
| One phase with a migration that needs an OK and a screen that does not | Two phases, with the migration last if nothing needs it |

**Depends on** is for real order only. Write `1 (after your OK)` when building on phase 1 would be wasted if the user rejects it: stored data, sign-in, permissions or secrets. For looks and wording, a plain `1` is enough.

## Extra care

Most phases need no remark. Write **Extra care** with the reason under **Details for the agent** when mistakes could pass the checks and show up later, somewhere else or for someone else. Typical reasons:

- stored data, sign-in or permissions
- things that happen at the same time, or in a certain order
- something many other places rely on
- many rules that interact, with no example in the repo
- a place listed under **Complexity hotspots** in the [project settings](conventions.md)

Size is not a reason: renaming something in 40 files needs no extra care.

## Needs you

One value per phase, in the phases table. It says whether the user is needed, when, and why. Nothing else in the plan repeats it.

| Value | Use it when |
| ----- | ----------- |
| `no` | A command, a test or the agent can show the result. This is the normal case |
| `yes, before: …` | The phase cannot start without something only the user has, such as an account |
| `yes, ask me before: …` | The phase does something on the [Always ask first](running.md#always-ask-first) list |
| `yes, after: …` | Only a person can judge the result |

- **Always `after:`** for sign-in, permissions, secrets, migrations and stored data that must survive, and for a device or program the agent cannot run.
- **Not for looks or wording the agent can check** with a screenshot or by reading. Those go in the check itself.
- **Not because the phase is hard.** A hard phase with good tests needs nobody.
- **Give the reason.** "yes, after: try the reminder on your phone, because I cannot receive texts".

## Good checks

| Too vague | Better |
| --------- | ------ |
| Booking works better | When two people book the same desk, the second one sees "Already taken" |
| Types updated | A booking without a desk is refused with the message from the design |
| Works on mobile | At 390 pixels wide, nothing scrolls sideways |
| Looks fine | The empty list shows the text and the button. Screenshot: `…/empty.png` |

- Each check can fail. Cover empty, error and no-access states when people or stored data are involved.
- Code that runs is checked by a test in the repo, not by a one-off try.
- One check per result is often enough. Do not write one for each step, or four that are nearly the same.
