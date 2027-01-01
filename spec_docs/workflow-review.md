# Spec workflow review

A review of the spec skill: its templates, guides and stage files. The evidence comes from a real coding project, [BoardCraft](https://github.com/Funder75/boardcraft). I read its 12 feature specs (10 finished, 2 active) and compared them with the code that was built.

The review covers five questions: why specs are hard to read, how to simplify the templates, how to involve you less, how to handle small features, and how to stop losing what you learn.

The skill has since been changed to follow this report. BoardCraft has not. The two live tests at the end of [section 8](#8-suggested-order) are still to do. The text below describes the skill before the change. Rule references such as `plan.md:41` are in `skills/spec/` or its `stages/` folder. Spec names such as `sheet-files` are folders in BoardCraft's [`spec_docs/`](https://github.com/Funder75/boardcraft/tree/main/spec_docs).

## Summary

1. **The documents have too many sections, and repeat themselves.** One fact can appear in six places in a design. The design can go from 13 sections to seven. The five check sections in each phase can become one list.
2. **Plans and results are hard to read.** More than half of their sentences contain a rule number, a code name or a workflow term. Designs are much better, at about 1 in 10. Many references only make sense if you remember what a label means.
3. **Questions come too late.** The questions at the start are useful. The costly ones come later, when a design is settled or the code is half built. The agent should do its technical homework first, then ask everything that could change the spec.
4. **You are asked to approve steps that need no decision from you.** In the simplest case, nine stops can become five step by step, or three with auto-continue. Going all the way through the build without stopping is possible too, but not recommended for most work.
5. **There is no light route.** The smallest BoardCraft spec is about 5,500 words.
6. **Findings are written down and then lost.** About 50 follow-up notes sit in archived folders that agents are told not to read. One `backlog.md` per project would fix that.
7. **The automatic checker has three faults.** One check does nothing on some machines. Two others report errors that are not there.

**My recommendation:** fix the checker, then start the backlog, then improve the wording. After that, change the stops and the templates, and build the light route on the new templates.

## 1. More readable specs

### What I measured

| File | Who reads it | Average sentence | Sentences with a rule number, code name or workflow term |
| --- | --- | --- | --- |
| Design | You | 9 words | 11% |
| Main file, with plan and results | You and the agent | 10 words | 55% |
| Technical spec | The agent, sometimes a developer | 10 words | 60% |

Length is not the problem. Sentences are already short. Code names are expected in a technical spec, so that file matters least.

### References you have to remember

The specs often use a label in place of an explanation. "SL2/R9 (refresh)" only makes sense if you remember that rule. The short name is a hint, not an explanation.

- **There are many to remember.** The 12 specs define about 530 labels, and refer to them about 1,300 times.
- **Some lists are only labels.** The "Covers" list should tell you what a phase delivers. But 182 of 227 items are a label and a short name. The first phase of `box-model-editor` lists 18 and explains none of them.
- **The checker rejects the better style.** A plain sentence with "(G3)" at the end is reported as an error, because the short name is missing.

### Why it happens

- **The guide limits length, not vocabulary.** Its only word-choice rules are to spell out abbreviations, put meaning before code names, and name problems plainly.
- **The writer copies what it has just read.** Before writing a design, the agent is pointed at about 17,000 words of dense instructions.
- **The instructions are full of rule numbers nobody can look up.** The skill cites labels such as `R3 (path identity)` about 700 times. Most come from old specs for the skill itself. Of 67 labels, 43 have more than one meaning.
- **The rules ask for a label, not an explanation.** A reference is correct as soon as it has its short name (`writing-style.md:40`). No rule says that the sentence must make sense without it.
- **The main file has two readers.** You need to know what you get and how it went. The agent needs labels, links and test names. Both are mixed in the same paragraphs. One result in `box-model-editor` is a single paragraph of 248 words.
- **The checker enforces the noise.** It reports a label without a short name. It never reports jargon, long paragraphs or a missing explanation.
- **Nobody reads as an outsider.** The final re-read asks whether a developer could build it (`design-quality.md:19`), not whether a product owner would understand it.
- **Chat is not covered.** The guide applies to documents and audit reports only (`writing-style.md:3`).

### Real examples, rewritten

| In BoardCraft today | Plain version |
| --- | --- |
| "SL1 (settings files) is split, because only its desktop user file needs a person. That phase is numbered 1.2 and runs last, so its sign-off holds nothing up." | You only need to check the settings file in the desktop app. That part is built last, so nothing waits for you. |
| "**Tier reason:** High — load order and tab lifecycle decide the view, and both file hosts change together." | **Difficulty:** high. What you see depends on what loads first, and the browser and desktop versions must change together. |
| "Pre-code Lands in: `.env.example` did not yet contain `BOARDCRAFT_PROJECT_PATH`; this phase added that key" | Added the project folder setting to `.env.example`. |
| "Tech promote and phase promote both use the same propose → wait → write shape (soft-promote confirm when open questions remain)." | Before writing the technical spec or the plan, the agent shows you a proposal and waits. If questions are still open, it asks whether to go on anyway. |

The 248-word result in `box-model-editor` could start like this, with the agent's details below it:

> - **It works.** You can set size, spacing and position directly in the diagram.
> - **Checked:** all 380 tests pass. An agent also tried all 14 checks on a copy of the sample game.
> - **Worth knowing:** an invalid length keeps the field open and shows an error.
> - **Needs you:** nothing.

### What to change

**1.1 Add a vocabulary rule to the style guide.** Suggested text:

> Write for someone who has never seen this workflow. Use everyday words. If a term is not known outside this project, replace it or explain it in the same sentence. Never use the workflow's own terms in a design, in a summary or in chat. Say what you mean in a plain sentence, then put any reference in parentheses at the end. This also applies to questions and status messages.

Add the rewrites above as examples. The guide's current "good" example contains a code name and two rule numbers (`writing-style.md:80`).

**1.2 Write the sentence first, then the reference in parentheses.** A reference shows where to read more. It never carries the meaning. The test is simple: delete everything in parentheses, and the sentence must still tell you what happens.

| In BoardCraft today | Plain sentence, then the reference |
| --- | --- |
| "G3 (per-axis size)", as a line in "Covers" | Width and height can each have their own size mode (G3). |
| "SL2 (merged settings), without loading or watching the user file", as a line in "Covers" | Combines the settings from all sources. Your personal settings file comes in a later phase (SL2). |
| "The name is already in use. G3 (rename) explains it in the dialog.", as something that can go wrong | If the name is already in use, the rename dialog says so (G3). |
| "Adding an empty folder (later). A folder dropped from outside is copied. See G6 (drop from outside)." | Adding an empty folder comes later. Dropping in a folder from outside is included, and copies it (G6). |

- **Use it everywhere:** designs, technical specs, phase plans, audit reports and chat. "Covers" lists get one plain line per item.
- **Name the file when the reference points to another one,** and make it a link: ([G2 in the design](./example.design.md)).
- **Drop the short name inside the parentheses.** The sentence already says it. The short name stays in the heading where the label is defined.
- **Leave out references that don't help.** If nobody would need to look it up, the sentence is enough.
- **Keep the full rule in one place.** A plain half-sentence about a rule is not a copy of it. The style guide should say so, or agents will go back to bare labels.
- **Update the checker.** It should accept "(G2)" and warn when a label stands outside parentheses. Headings are the exception. The check that every goal is covered also looks for short names, so it must change before the "Covers" lists do.

**1.3 Rename the headings people see.** Some of these sections disappear with the simpler templates ([section 2](#2-simpler-templates)). The plain names apply to whatever stays.

| Today | Suggested |
| --- | --- |
| Close: automated / human | Needs you: no / yes |
| Gates, Check, Done when | Checks (one list) |
| Close-out | Result |
| Tier | Difficulty |
| Pre-flight | Questions before we start |
| Ask-before | Ask me before |
| Awaiting sign-off | Waiting for you |
| Lands in | File |
| Shared, SL1 | Used by several parts, Part 1 |
| Covers | Delivers |
| Promote to tech specs | Write the technical spec |
| Promote to implementation phases | Plan the work |
| Combinable with, Ran while awaiting | Show only when used. None of BoardCraft's 30 phases used them |

**1.4 Add an outsider read before you see anything.** A fresh agent gets only the design, or only the summary at the top of the main file. It lists every word or sentence it would have to ask about, and the writer fixes them. This costs you no extra step.

**1.5 Let the checker warn about readability.** It can flag sentences over 25 words, paragraphs over 80 words, labels outside parentheses, words from a banned list, and unexplained abbreviations. Start with warnings, so existing folders do not fail.

**1.6 Remove the dead rule numbers from the skill.** Most point to specs that are gone, so keep the sentence and drop the label. Where a label still leads somewhere, use the form in 1.2. This makes the instructions shorter and removes the style the agent is copying.

## 2. Simpler templates

### What is wrong with the outline

- **The same fact is told many times.** In the `explorer-file-actions` design, the system trash is covered in six places: two goals, a journey, a concern, a note and a decision. The template asks for this, because all of those sections describe the same behaviour.
- **What needs your answer comes late.** Open questions are the tenth of 13 sections in the design template. Decisions come twelfth. In BoardCraft, decisions take up between 12% and 32% of a design, near the end.
- **The main file is mostly a record of checks.** 71% of its words are about checking. Each phase spreads that over five sections: Test plan, Acceptance scenarios, Done when, Gates and Close-out.
- **The best summary is at the very end.** "As built" says in 60 to 470 words what was delivered. It comes after 1,500 to 7,300 words of plan and evidence.
- **Empty fields are filled in anyway.** The technical specs say "n/a" 244 times. "Flags: n/a" alone appears 54 times.
- **The technical spec never lists its files in one place.** They are spread over 12 to 54 "Lands in" lines per spec.
- **Feature and bugfix share one template.** It has two sections with nearly the same name, and notes on which one to delete.
- **The templates are mostly instructions.** 72% of the words in the four spec templates are hidden notes to the agent, full of rule numbers. None contains a finished example to copy.

### What to change

**2.1 Give each file one question to answer.**

| File | Question | Written for |
| --- | --- | --- |
| Design | What will change, and why? | You |
| Technical spec | How will it be built? | The developer or agent |
| Main file | Where are we, and how did it go? | Both |

**2.2 Cut the design from 13 sections to seven, with the important things first.** BoardCraft's designs already leave out some empty sections and use 8 or 9. Their sentences read well, so this is about structure, not wording.

```markdown
# Title
**What changes:** one sentence
**Why:** one sentence

## Needs your decision     only when something is open, with a suggested answer
## Done when               what you will be able to see or do, as a checklist
## How it works            a short walk-through, only when there are steps to follow
## Not included
## Choices made            what was chosen, why, and what was rejected
## Worth knowing           risks, limits and things that must not change
```

| Today | Where it goes |
| --- | --- |
| Proposal | The opening lines |
| Open questions | Needs your decision, moved to the top |
| Goals and acceptance criteria | Done when. Exact details stay, as points under each item |
| User journeys, Experience and states, Users and context | How it works |
| "Goes wrong when" and "Covers" in a journey | Done when, if it is a real requirement. Otherwise removed |
| Out of scope | Not included |
| Decisions | Choices made, but only when there was a real alternative |
| Constraints, Concerns, Notes | Worth knowing |
| Problem and current behaviour | The "Why" line, or Worth knowing |
| Problem and expected behaviour | The bugfix template (2.4) |
| Glossary | Removed. Explain the word where it is used |

This is how BoardCraft's `rotate-and-appearance` design could look. It is shortened here. The real one would have more items and details.

```markdown
# Rotate, scale and appearance
**What changes:** Designers can rotate and scale a layer, and set its border,
corners, outline and shadows in the Visual editor.
**Why:** Tilted badges and drop shadows are common on cards. Today they must be
written by hand.

## Done when
- [ ] You can turn a layer with a handle on the canvas, or by typing an angle (G1).
  - Holding Shift turns it in steps of 15°.
  - The layer turns around its centre, and its neighbours do not move.
- [ ] You can scale a layer across and down (G2).
- [ ] A turned or scaled layer can still be moved and resized (G3).
- [ ] One section holds border, corners, outline and shadows (G4).

## How it works
1. Select the badge and drag the rotate handle.
2. Drag the badge to the corner of the card, and make it wider with a side handle.
3. Type 12 in Angle for an exact tilt.

## Not included
- Scaling by dragging on the canvas (later).
- Rotating several layers at once.

## Choices made
- **Layers turn around their centre.** Designers expect it, and it needs no extra
  setting. Rejected: a setting for the centre point.

## Worth knowing
- A turned layer inside an unevenly scaled group has no canvas handles. The fields
  in the inspector still work.
```

**2.3 Tell each fact once.** "Done when" holds what must be true. "How it works" only shows the order of events. "Choices made" only explains why. If a choice just repeats a goal, put the reason under the goal instead. The trash example then needs two places: the requirement, and the reason for it.

**2.4 Give bugfixes their own short template.** What happens now, what should happen, what must stay the same, the cause, and how we check it.

**2.5 Open the technical spec with an overview.** Start with the approach in three to five sentences. Then describe each part: what it does, its files listed once at the top, and its rules as plain bullets. Use a table only for real data, such as fields or error cases. Drop the extra "Rules" heading, and every field that would say "n/a".

**2.6 Put status and result at the top of the main file.**

```markdown
# Title
**Status:** building phase 2 of 3
**Needs you:** no
**Read more:** design, technical spec

## Result                  filled in when finished: what was delivered, and what differs from the design
## Decided for you         what the agent settled without asking, and why
## Phases                  name, status, needs you. Add a column only when it is used
## Phase 1: name
What exists when this phase is done, and what it leaves alone.
### Checks
### Details for the agent  tests to write, build order, links
```

Each result is told once. Today, one known gap in `user-workspace-settings` appears in the phase result, under Follow-ups, and under As built.

**2.7 Turn the five check sections into one list.** Each check is one line, and the result is added to that line. This check from `studio-chrome` is spread over three sections today:

> - **Scenario:** "A1.3 — Closing the last tab shows the empty prompt. Journey: Switch and close tabs, step 3. Check: agent. Given more than one dummy file is open. When the designer closes every tab. Then the content area shows No file open and Open a file from the project explorer."
> - **Gates:** "A1.3 | agent | Browser observation of the empty tabs copy"
> - **Close-out:** "A1.3 empty copy No file open / Open a file from the project explorer."

With one list, it becomes:

> - [x] Closing the last tab shows "No file open" and how to open one. **Checked by:** an agent, in the browser.

Write long evidence only when a check fails or a person has to judge it.

**2.8 Do not require one check per journey step.** The plan step calls every unchecked step a gap (`plan.md:117`). In `box-model-editor`, this gives four almost identical checks: select the title, the badge, the box and the footer, and see that the same panel opens. One is enough.

**2.9 Replace five fields with one.** Close, Check, Gates owner, Pre-flight and Ask-before all describe whether a person is needed. One "Needs you" line per phase, with the reason, says the same.

**2.10 Replace most hidden notes with an example.** Keep one short hint per section, and move the rules to the stage file that uses them. Ship one finished example, written in plain language, for each template. Agents copy what they see, so a good example teaches more than a page of rules.

**2.11 Let the small page be the start of the full design.** Both use the same headings: What changes, Why, Done when, Not included. When small work grows, the agent adds sections and never has to rewrite. See [section 4](#4-a-light-route).

**What to be careful with:** the checker looks for today's headings by name, including Goals, Phases, Done when, Gates and Close-out. It also uses them to confirm that every goal is covered by a phase. The templates, the checker and the update step for existing folders must change together.

## 3. Less human in the loop

**The principle: ask early, then leave you alone.** Answering a question at the start is cheap. Changing a settled design, or stopping halfway through the build, is not. So the interview stays, and everything after it has to earn its place.

### What came too late in BoardCraft

| What happened | When it could have been settled |
| --- | --- |
| The `explorer-file-actions` design already noted that the trash needs a new package, and that someone must approve it. The approval was recorded only with the plan. | In the interview |
| `file-editors` stopped in phase 2, until you approved one more package for the Markdown editor. | Mostly. The editor was tested before the spec, but the second package was missed |
| In the same phase, the editor turned out to rewrite a whole block after a small edit. The design promised otherwise, so the design and a check had to bend. | Maybe. The earlier test missed this kind of edit |
| `sheet-files` had a dialog for adding a Google Sheet. It was dropped after the plan was written, so the design and the plan had to change. | In the interview, as a question about scope |
| The `visual-layout-editor` design was reopened after the plan was written, and several parts changed. | Partly. Seeing a design also gives you new ideas, so changing it must stay easy |
| `user-workspace-settings` stopped because the build command failed. That fault had been known for nine days. | Never a question, if the finding had been kept ([section 5](#5-stop-losing-what-you-learn)) |

### Which stops should stay

This is the simplest case in the rules: a clear request, no open questions, no screens, one phase. The interview comes before these stops, and stays whatever you choose.

| # | Stop today | Rule | Step by step | Auto until ready to build | Auto all the way |
| --- | --- | --- | --- | --- | --- |
| 1 | Choose how far to go without stopping | `create-spec.md:192` | **Keep** | **Keep** | **Keep** |
| 2 | Approve the design in chat | `create-spec.md:207` | **Keep** | **Keep.** Today it is skipped | Out |
| 3 | Review the design file | `create-spec.md:377` | Out. Same content as 2 | Out | Out |
| 4 | Approve the shape of the technical spec | `tech-specs.md:65` | Out. "Short or split into parts" is the agent's job | Out | Out |
| 5 | Review the technical spec | `tech-specs.md:214` | **Keep** | Out. An agent reviews it | Out |
| 6 | Approve the list of phases | `plan.md:41` | Out. Joined with 7 | Out | Out |
| 7 | Start building | `SKILL.md:113` | **Keep**, with the plan shown | **Keep**, with the plan shown | Out |
| 8 | Ask to archive | `SKILL.md:91` | **Keep**, with the result shown | Out | Out |
| 9 | Confirm the archive | `implement.md:288` | Out. Same question as 8 | Out | Out |

That leaves five stops step by step, three with auto until ready to build, and one with auto all the way. The list of risks (3.6) can still stop any of them. If something is missing, or a person still has to check something, the archive waits.

### What to change

**3.1 Do the technical homework before the interview.** The agent reads the code, drafts the technical approach, and tries out anything uncertain, such as a new package. Then it asks. This will not catch everything, but it catches the kind of surprise that a little testing would show.

**3.2 Ask everything that could change the spec, before the design is settled.** The interview may be longer than today. It should cover:

- scope, and what is left out
- choices that affect what users see
- new packages, accounts, secrets and permissions
- commands that are not approved yet
- what a person must check, and what they need for it

Each question comes with a suggested answer. Asking one at a time is fine (`create-spec.md:150`). Today, packages and commands are first collected when the phases are planned (`plan.md:94`).

**3.3 Keep the choice between step-by-step and auto-continue, and add a third option.** This is what makes "one approval for everything" optional.

| Option | What happens after the interview |
| --- | --- |
| Step by step | The agent stops at the design, the technical spec, the plan and the result |
| Auto until ready to build | The agent shows you the design once. Then it writes the technical spec and the plan, and shows you the plan before it builds |
| Auto all the way | The agent designs, plans, builds, checks and archives without stopping, then shows you the result |

**Discourage the last option lightly.** List it last, never as the recommended choice, and say why in one line. Do not ask for an extra confirmation. Suggested text:

> **Auto all the way:** best for small, low-risk work. You see the design only when it is already built, so changes cost more.

**3.4 Show the design once, unless you chose to go all the way.** It is the last cheap moment to change your mind. Today auto-continue always skips it. With auto all the way, the final message links to the design and lists what was decided for you.

**3.5 Let the agent settle small questions, and show them to you.** Today any open question ends auto-continue (`stage-detection.md:16`), and you must switch it on again afterwards. Instead:

- If the answer changes what users get, or is costly to undo, the agent asks. After your answer, the run continues by itself.
- Otherwise it picks the sensible option and writes it under "Decided for you" in the main file.
- The final message repeats that list, with the reason for each. You can change any of them by replying.

For example: "The rotate handle is hidden while a layer cannot turn. Reason: a visible handle that does nothing looks broken."

**3.6 Always stop for a short list of risks,** unless you already answered it in the interview:

- sign-in, permissions, secrets and outside accounts
- stored data, migrations, and deleting or overwriting files
- changes to something other systems depend on
- a new package
- commits, branches and pull requests, as today

**3.7 Ask a person only for what an agent cannot check.** BoardCraft had 32 checks for a person in its finished features. No rejection is recorded, and two of the checks were later also run by an agent. Keep real sign-ins, other devices, and whether something looks right. Collect them in one short list at the end.

**3.8 End with one message.** It says what changed, how it was checked, what was decided for you, and what is worth a look.

**What to keep as it is:** the agent review after each phase. In `file-editors` it found that switching project during a save could go wrong. In `user-workspace-settings` it found that the file list could appear before the settings were read.

**What this would mean for three BoardCraft features,** with auto until ready to build. You would also see the plan once, before the build starts.

| Feature | In the interview and design | At the end |
| --- | --- | --- |
| `box-model-editor` | Scope, behaviour and the design | The result |
| `sheet-files` | The same, plus the new packages and the Google account setup | The result, and a real sign-in to try |
| `explorer-file-actions` | The same, plus the trash package | The result, and deleting and dropping files to try on a Mac |

**The trade-off:** the start takes longer, and a wrong small decision is found later than today. The "Decided for you" list, the agent review and the tests limit that risk.

## 4. A light route

### What BoardCraft shows

- **Large features are in proportion.** BoardCraft has about 15,000 lines of feature specs, and 46,500 lines of code and tests.
- **Small features pay the same entry fee.** `studio-chrome` was a first screen with dummy content. Its spec added 1,072 lines, and its code 978.
- **Small work seems to avoid the workflow.** No spec is under 5,000 words. Small items wait in [`ideas.md`](https://github.com/Funder75/boardcraft/blob/main/spec_docs/ideas.md), or are fixed in commits named "fixes" with no record of what was wrong.
- **Phases are not always needed.** The [`rotate-and-appearance`](https://github.com/Funder75/boardcraft/tree/main/spec_docs/rotate-and-appearance) feature was saved 43 minutes after its spec, with about 4,000 lines of code and tests and no phases.
- **But nothing recorded that it was built.** The folder still says it is waiting for a plan.
- **"Small" can be misleading.** `explorer-file-actions` began as four bullets under "small stuff". It now has 9 goals, 4 phases, 28 checks and about 13,800 words. A full spec is right for deleting and overwriting files. It is not needed for "Reveal in Finder".

Create cannot suggest skipping the folder (`create-spec.md:121`), and the technical spec is always written (`tech-specs.md:33`).

### This was tried before

An earlier "lite" mode was removed. The skill's own review of it said: "Lite shortens gates, not reading." It also asked you to pick a size. A new version should avoid both mistakes: **one file, one page, and the agent picks the size.**

### What to change

**4.1 Four sizes, chosen by the agent and stated in one line.** You can always overrule it.

| Size | When | What you get |
| --- | --- | --- |
| No spec | The change fits in a sentence or two | The change itself |
| Small | All of the conditions below hold | One page, no technical spec |
| Medium | Real design choices, but one session can build it | Design, technical spec and result. No phases |
| Large | Several sessions, or parts that must be checked separately | Design, technical spec and phases |

A feature is small when it has one visible result, follows an existing pattern, needs no real design choice, touches nothing on the risk list, and fits in one session.

**4.2 One file with a hard limit of one page.** This uses a real item from BoardCraft's `ideas.md`. I have not looked for the cause, so the agent would fill in the details after reading the code.

```markdown
# The selection frame keeps the right size after resizing

**What changes:** When you resize a layer and let go, the frame around it
matches the layer. Today the frame jumps to a wrong size, while the layer
itself is correct.
**Why:** It looks as if the resize failed.

**Done when**
- [ ] After a resize, the frame matches the layer.
- [ ] The same holds for a rotated layer, and at any zoom level.
- [ ] Undo brings back both the layer and the frame.

**Not included:** changing how resizing or snapping works.
**Decided for you:** saved files are treated as correct, so only the frame changes.
**Files:** the canvas and its selection frame in `apps/studio/src/visual-editor/`.
**Needs you:** no

**Result:** (filled in after the work: what changed and how it was checked)
```

**4.3 Grow only when needed.** If the work turns out bigger or riskier, the agent stops, says why, and uses the page as the start of a full design.

**4.4 Offer to split a mixed list.** The harmless parts can be built as small work, and the risky parts get a full spec. For the explorer, "Reveal in Finder" and "Open as text" could go first.

**4.5 Always write a result, also without phases.** When asked what is next, the agent should also check whether the files and functions in the technical spec already exist. If they do, it offers to write the result and archive.

## 5. Stop losing what you learn

### What happens today

| What was learned | What happened next |
| --- | --- |
| **The main build command builds the studio twice, and the two can block each other.** Noted on 22 December in `file-editors`. | It was archived with the spec. On 31 December the command failed three times and blocked `user-workspace-settings`. The next spec asked for approval again. It is still the default for High in the [project settings](https://github.com/Funder75/boardcraft/blob/main/spec_docs/README.md). |
| **Starting the desktop app is an approved command.** | First approved for `desktop-studio`, and listed in the project's `AGENTS.md` from 22 December. `multi-window` and `visual-layout-editor` asked again after that. The skill only looks in its own settings. |
| **Opening the project menu logs a warning.** Noted on 20 December in `studio-chrome` for "a later slice". | The same warning was later pasted by hand into `ideas.md`. |
| **Screenshots prove that checks passed.** | They are not in the repo. 8 of the 10 finished specs refer to temporary or personal folders instead. |
| **A spec is finished and archived.** | Two active specs still describe `user-workspace-settings` as active, at its old address. `visual-layout-editor` has a link that broke when it was archived. |

The phase results hold about 50 follow-up notes. Some are settled by now, but nothing shows which. Agents are told not to read other archived folders (`implement.md:274`), so these notes are hard to find again.

### What to change

**5.1 Give every project one `spec_docs/backlog.md`.** It holds everything that is not a spec yet: handwritten notes, ideas, features, chores and follow-ups. It has three sections, so you only have to judge how big something is.

```markdown
# Backlog

Work that has no spec yet. Write anything here, in any form.
Delete an item when you create its spec, or when it is done or dropped.

## Small tasks and loose ideas

- Detailed tooltips in the Visual editor
- `pnpm build` builds the studio twice. Change the default check.
- Inline images in text, such as `[img:name]`

## Bigger work

### Data files in designs
Use values from data files in Handlebars and Vue designs. The code editor should
suggest the data paths.

### Desktop licence and activation
Sell the desktop app, and keep the game folder as ordinary files.
Still to decide: one price, or a free core with paid features?

## Follow-ups

- Closing the window does nothing if the studio page did not load
  (from [file-editors](./archive/file-editors/file-editors.md))
```

- **Small tasks and loose ideas** are one line each. They can be done directly, or as a one-page spec.
- **Bigger work** gets a heading and as many notes as you like. It is ready to become a spec. A loose idea moves here when you start to describe it.
- **Follow-ups** come from finished specs.

How the skill should use the file:

- **Setup creates it,** next to the README and the archive folder (`repo-and-bootstrap.md:15`).
- **Existing projects get it too.** If there is an `ideas.md` or `todos.md`, the agent offers to rename it and never overwrites it. The update command can do this for projects that are already set up.
- **You write freely.** The agent adds follow-ups, but does not rewrite your notes.
- **Archiving moves open follow-ups here,** with a link to the spec. Anything not moved is dropped with a reason.
- **Creating a spec deletes its item,** after its notes are copied into the spec's source. The list then only holds open work.

**5.2 Save approved commands in the project settings.** When you approve a command that will be needed again, the agent saves it and tells you. It also looks in the project's own instructions, such as `AGENTS.md`, before asking.

**5.3 Fix a default that failed.** When a build or test command is replaced in one spec, offer to change the project default at the same time.

**5.4 Ask one question at the end.** "Should the project settings change because of this?" The agent suggests the answer. With auto all the way, this is part of the final message.

**5.5 Keep evidence that lasts.** Save the few important screenshots in the spec folder. Otherwise describe what was seen, without a file name.

**5.6 Update links when a folder moves.** The checker could report broken links between specs.

## 6. Bugs and contradictions

| Problem | Where | Fix |
| --- | --- | --- |
| **The goal check does nothing on some machines.** It should report goals that no phase delivers. The `mawk` 1.3.4 tool installed here does not understand the `{2,4}` pattern, so a test folder that should fail passes. GitHub's own checks pass, so this stays hidden. | `scripts/validate:1151` | Replace `#{2,4}` with `###?#?`. I tried this on a copy: the test folder then fails as it should, and the other results stay the same. |
| **The checker says a result is empty when it is not.** It only understands text on the same line as "Verified:". It reports 16 finished phases in 6 BoardCraft specs, and all 16 have results. | `scripts/validate:1408`, `:1415` | Accept a date after "Verified" and a list below it. I tried this on a copy: all 16 reports disappear, and the test folders give the same results. |
| **The checker reports ordinary text as a mistake.** A sentence such as "the form has questions Q1 and Q2" in a technical spec gives two errors. | `scripts/validate` | Stop checking plain `Q` numbers outside the main file. |
| **The checker does not run after the build or at archive.** It reports 67 problems in 9 of the 10 finished specs. 16 are the false ones above. 50 are labels without a short name in the main file. | `implement.md` | Run it before archiving. Fix the false reports first. |
| **The technical spec step never runs the checker.** | `tech-specs.md` | Run it, as the create and plan steps do. |
| **Two rules disagree about a skipped technical spec.** One says stop. The other says continue at low difficulty. | `implement.md:11`, `:33` | Remove the second. Then add a clear rule for small work, which has no technical spec. |
| **Two rules disagree about phase details.** One forbids repeating the "Close" value in a phase. The other checks that both copies match. | `plan.md:109`, `design-quality.md:67` | Remove the second. |
| **Old names remain.** "Non-goals" and "deliverables" are still used after being replaced. | `design-quality.md:106`, `:120` | Use the current names. |
| **Some pointers lead nowhere.** The bootstrap command points to a section that moved. Help points to a list of commands that users cannot find, and the README template copies that into every project. | `skills/spec-bootstrap/SKILL.md:13`, `SKILL.md:60`, `templates/spec-docs-readme.md:49` | Point to the real location, or list the commands. |

## 7. Smaller inconveniences

- **The instructions are very long.** A full run from idea to archive points the agent at about 43,000 words, if it reads each file in full. That makes rules easier to miss.
- **Some of the text explains retired ideas.** I counted about 7% in the first version of this review. It says what not to do with old file names and modes. Keep that in one file for old folders.
- **The same rules are repeated.** The lookup of project settings is mentioned in 10 files, and auto-continue on 43 lines. State each once and link to it.
- **Some paragraphs are walls of text.** The longest is 327 words (`implement.md:164`). The style guide's own limit is four sentences.
- **A shared section sits in the wrong file.** Planning and building both need the project-settings lookup, which lives in the 7,600-word create file. Move it to its own short file.
- **Setup is a 13-question interview without homework.** The agent could read the repo first and suggest an answer to each question. You then confirm or correct.
- **Difficulty levels hardly separate anything.** Of BoardCraft's 30 phases, 26 are High, 4 are Medium and none are Low. A yes or no, "needs extra care", would say as much.
- **The project README goes stale.** BoardCraft's copy names `/spec_promote`, which is now `/spec-promote`. Keep only the project's own settings in the copy, and link to the rest.
- **Designs lock too early.** A design is locked when the technical spec is written. Lock it when the build starts, so late ideas are still cheap.
- **Phase numbers do not follow the build order.** `user-workspace-settings` runs in the order 1.1, 2, 3, 1.2.

## 8. Suggested order

[Pull request 15](https://github.com/Funder75/spec-skill-set/pull/15) is still open and edits many of the same files. Merge or close it first.

| Step | What | Size | Result for you |
| --- | --- | --- | --- |
| 1 | Bugs and contradictions (section 6) | Small | Checks you can trust |
| 2 | The backlog, saved approvals, fixed defaults (section 5) | Small | No repeated questions, no lost findings |
| 3 | Vocabulary rule, sentences before references, outsider read, warnings (1.1, 1.2, 1.4, 1.5) | Small | More readable text, without changing the file format |
| 4 | Homework first, fewer late stops, the third auto-continue option (section 3) | Medium | Questions early, then quiet |
| 5 | Simpler templates, plain headings and one list of checks (section 2, 1.3) | Large | Shorter documents, with what you need first |
| 6 | The small and medium sizes (section 4) | Medium | Small work stays small |
| 7 | Remove rule numbers, history and repetition (1.6, section 7) | Large | Shorter, more reliable instructions |

Steps 5 and 6 change the file format, so existing folders need an update step. Do them together, because the small page uses the new headings.

**How to tell it worked:** rewrite one existing BoardCraft design with the new template, and give both versions to someone outside the project. Then build one small and one large feature. Count how many questions came after the design was approved.

## 9. Decisions

These are settled.

| Question | Your answer | Where |
| --- | --- | --- |
| May the agent go through the build and the archive without stopping? | Yes, as an option that is lightly discouraged | 3.3 |
| Must the choice between step-by-step and auto-continue stay? | Yes | 3.3 |
| May the agent settle minor questions itself? | Yes, and it must show them afterwards | 3.5, 2.6 |
| May the agent save approved commands in the project settings? | Yes | 5.2 |
| May work that fits one session skip the phases? | Yes | 4.1 |
| May small work skip the technical spec? | Yes | 4.1 |
| Should auto-continue show the design once? | Yes, unless you chose to go all the way | 3.4 |
| Should there be one list for ideas and follow-ups? | Yes: `backlog.md`, with three sections, created at setup | 5.1 |
| May checks, evidence and results become one list? | Yes | 2.7 |

No questions are open.

## How I did this

I read the main skill files, templates and guides, and parts of the checker. In BoardCraft I read the specs, the project settings, the ideas list and the commit history. I ran the checker on all 12 BoardCraft specs and on the test folders. I tried the two checker fixes on copies.

- **The stop count comes from the rules**, not from watching a live run. BoardCraft only shows what was written down. Chat questions and unrecorded problems are not visible.
- **"Could have been settled earlier" is my judgement**, based on what the specs say was known at the time.
- **The reading percentages are estimates.** They use my own short list of workflow terms, and leave out headings, tables and code blocks.
- **BoardCraft is one project by one author.** Nothing here tests the tracker, epic or multi-package parts.
- **I did not build or run BoardCraft.** Statements about test results come from its specs.
