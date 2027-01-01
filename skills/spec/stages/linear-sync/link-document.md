# Linear: link and description

Read [Before writing to Linear](../linear-sync.md#before-writing-to-linear) first.

## Link-back

Once per spec or epic, when `work_item` has just been set to a real id, or during a sync. Skip it when the user chose **Leave it**.

1. Post a comment on the issue, or on the project of an epic: `*Repo canonical: …/spec_docs/<slug>/*`, with the full path of the folder in the repo. Keep the wording: later syncs look for it.
2. When the project settings name a label for the design stage, add that label. Keep all others.
3. Add a link only when a real web address exists, such as the repo on GitHub. A path alone is not a link.
4. Store the address that Linear returns in `tracker_spec_url`, or `linear_project_url`.

This never changes the description.

## Description

Written only by a sync that the user asked for, after they chose what it should say. It always starts with this line:

`*Repo canonical. Do not edit binding content in Linear. Synced from slug <slug> on branch <branch>.*`

Write `unknown` when git cannot name the branch.

| Choice | Text after that line |
| ------ | -------------------- |
| **Short** | The title and **Proposal**. For a small page, the title, **What changes** and **Why**. For an epic, the title and **TL;DR** |
| **Full** | The whole design, epic or small page, without its header. Never the technical spec or the main file |
| **Custom** | Exactly the user's text |
| **Leave it** | No change |

**Out of date.** When the proposal, goals or **Out of scope** change on a linked spec, tell the user once that `/spec linear sync` refreshes the text in Linear. A status change does not count.

**Someone edited the text in Linear.** When you know this, ask before replacing it: replace it with the repo's version, leave it this time, or stop changing descriptions. Never overwrite it without asking, and never copy it into the repo.
