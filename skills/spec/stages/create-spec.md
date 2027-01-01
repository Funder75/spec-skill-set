# Create a full spec

Writes the design and the main file, gets the one approval, and carries on to the technical spec. Read [running.md](../running.md) first, and [writing-style.md](../writing-style.md) before writing. For a small change use [small.md](small.md). For an epic, or a spec listed in one, start with [epic.md](epic.md).

## 1. Understand

1. Read all of the input: the message, every document it points at, or the ticket ([repo-and-bootstrap.md](../repo-and-bootstrap.md) › Work items).
2. Read how the code does this today ([repo-and-bootstrap.md](../repo-and-bootstrap.md) › Read the repo). Reuse what [explore.md](explore.md) already found.
3. If `spec_docs` has no `README.md`, do Bootstrap in the same file.
4. Settle for yourself, without asking: the size, the slug, feature or bug fix, and which `spec_docs`. State them in one line.

Before you go on, you should know who starts where, what they do, what they end with, and what can go wrong. For a bug fix, you should know what happens today, what should happen, and what must stay the same.

## 2. Ask once

Collect the open points, each with a suggested answer, as [running.md](../running.md) › Questions describes. Then choose when to ask them, so that the user is stopped once and not twice:

- **Normally, together with the summary in step 5.** Write the design with your suggested answers in the meantime.
- **Now,** only when another answer would change most of the design.

Typical questions that matter:

- what is in and what is out, when the request can be read in two ways
- which of two designs, when users would notice the difference. Describe each in a sentence, with your pick
- whether data is stored, and what happens to data that already exists
- anything you already know is on the **Always ask first** list

For a feature with a new or changed screen layout, you may add one line: "Want a wireframe? I suggest no." See [wireframe.md](wireframe.md).

When nothing needs asking, skip this step.

## 3. Write

Create `spec_docs/<slug>/` with two files:

- **`<slug>.design.md`** from [templates/design.md](../templates/design.md).
- **`<slug>.md`** from [templates/root.md](../templates/root.md), down to **Assumptions**, with `progress: design` and `tech: pending`. Set `schema_version` to the number in [SCHEMA_VERSION](../SCHEMA_VERSION).

What the design needs:

- **Everything users will notice is decided** or is an open question. Nothing is left to be discovered later.
- **Feature:** every goal that users see appears in a journey, with what goes wrong. With a visible change, describe the screen in **What people see**, including empty, error and no-access states. With nothing to see, write one line that says why.
- **Bug fix:** three lists instead of journeys: what happens now, what should happen, and what must not change. Then the cause in plain words.
- **Out of scope** names real things someone might expect.
- **No files, code types or component settings.** Those go in the technical spec.

## 4. Check before the user sees it

1. Run the checker, `scripts/validate` in this skill's folder, on the folder. Fix every error, and every warning in text you wrote. If it cannot run, say so, and look by hand for leftover `{{…}}`, comments, and numbers without a short name.
2. Look for contradictions between goals, journeys and **Out of scope**.
3. Do the [outsider read](../design-quality.md#outsider-read) and fix what it finds.

## 5. Get the one approval

Show a short summary in chat, not the whole file:

- **What changes** and **why**, in one or two sentences each
- **What you will be able to do:** the goals, one plain line each
- **Not included**
- **What I assumed**
- **Anything that needs a separate yes** from the **Always ask first** list, including a new dependency by name
- a link to the design

End with: "Reply 'go' and I'll build it and report back when it is done." With unanswered questions, put them in the same message.

- **On approval:** write `**Approved:** <date>` in the main file and carry on with [tech-specs.md](tech-specs.md).
- **On a correction, or an answer that differs from your suggestion:** change the design. Carry on if the message also says go. Otherwise show what changed and ask again.
- **`risky work only`:** show the summary and carry on without waiting.
- **The user asked only for a design:** stop here.

## Linear

When the request came from a ticket, link the spec to it after writing: [linear-sync/link-document.md](linear-sync/link-document.md) › Link-back. If Linear is not available, say so once and carry on. Creating a spec never fails because of Linear.
