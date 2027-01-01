# Spec workflow review

A review of the spec skill, based on how it was used in a real coding project: [BoardCraft](https://github.com/Funder75/boardcraft). I read its 12 feature specs (10 finished, 2 active) and compared them with the code that was built. The review covers five questions: why specs are hard to read, how to involve you less, how to handle small features, how to simplify the templates, and what gets lost along the way.

This is a report only. Nothing in the skill or in BoardCraft has changed. Rule references such as `plan.md:41` are in `skills/spec/` or its `stages/` folder. Spec names such as `sheet-files` are folders in BoardCraft's [`spec_docs/`](https://github.com/Funder75/boardcraft/tree/main/spec_docs).

## Summary

1. **The designs are good. The plans and results are hard to read.** About 1 in 10 design sentences contains a rule number, a code name or a workflow term. In the file that holds the plan and the results, it is more than half. That is also the file you need to approve work and see what happened.
2. **You are asked the same things again.** The command that starts the desktop app was approved in three separate specs. A build command known to be faulty on 22 December was still the default on 31 December, and blocked a feature that day.
3. **Findings are written down and then lost.** The finished specs hold about 50 follow-up notes. They sit in archived folders that the skill tells agents not to read.
4. **There is no light route.** The smallest spec is about 5,500 words. One feature was built without the planning step, and the workflow never noticed.
5. **The plan file is mostly about checking.** 71% of its words are checks and evidence, spread over five sections per phase. One list can replace them.
6. **The checker has three faults.** One check does nothing on some machines. Two others report errors that are not there.

**My recommendation:** fix the checker, then stop losing findings and approvals, then make plans and results readable. After that, reduce the stops, add a light route, and simplify the templates.

## What changed since the first version

The first version used the specs for this skill itself. Those are unusual: they are about the workflow, so they are full of its terms. BoardCraft gives a fairer picture.

| First version said | Now |
| --- | --- |
| About half to two thirds of design sentences are hard to read | **Too harsh, and a poor sample.** Counted the same way, those specs score 21% to 43% and BoardCraft's designs 11%. The problem is in plans and results |
| Specs are too large compared with the code | **Only for small features.** BoardCraft has about 15,000 lines of feature specs and 46,500 lines of code and tests |
| The simplest feature stops for you nine times | **Still true in the rules.** BoardCraft shows which stops earn their place |
| There is no small-feature route | **Still true.** The evidence is now about skipped steps, not only word counts |
| You must remember what labels such as G2 mean | **Confirmed.** 80% of the "Covers" items in BoardCraft are labels with no explanation |
| Cut the design from 13 sections to seven | **Softened.** BoardCraft's designs use 8 or 9 sections and read well. A light trim is enough |
| Turn the five check sections into one list | **Confirmed, and more important than the design.** See [section 4](#4-simpler-templates) |
| Rename "Combinable with" and "Ran while awaiting" | **Remove them instead.** None of the 30 phases used them |
| Lost follow-ups, repeated approvals, missing evidence | **New.** See [section 5](#5-stop-losing-what-you-learn) |

## 1. Readable plans and results

### What I measured

| File | Who reads it | Average sentence | Sentences with a rule number, code name or workflow term |
| --- | --- | --- | --- |
| Design | You | 9 words | 11% |
| Plan and results | You and the agent | 10 words | 55% |
| Technical spec | The agent, sometimes a developer | 10 words | 60% |

Sentence length is fine everywhere. Code names are expected in a technical spec, so I would leave that file mostly alone.

The designs show that the skill can write plainly. This is from `rotate-and-appearance`:

> While resizing, the dragged edge follows the pointer. The opposite edge or corner stays in place.

### Labels you have to remember

The specs often use a label where you need an explanation. "G7 (size limits) stops the handle at the limit" still makes sense. "SL2/R9 (refresh)" does not, unless you remember that rule.

- **There are many.** The 12 specs define about 530 labels and refer to them about 1,300 times.
- **The "Covers" lists are mostly labels.** They should tell you what a phase delivers. But 182 of 227 items are only labels with a short name. Phase 1 of `box-model-editor` lists 18 and explains none.
- **The rules ask for this.** A reference is correct as soon as it has its short name (`writing-style.md:40`). No rule says that the sentence must make sense without it.

### Why plans and results are harder

- **One file has two readers.** You need to know what you get, what you must do, and how it went. The agent needs rule numbers, links and test names. Both are mixed in the same paragraphs.
- **No rule asks for a plain summary.** The style guide names a non-technical reader for the design only (`writing-style.md:7`). It does not cover questions or status messages to you at all (`:3`).
- **Results are work logs.** One paragraph in `box-model-editor` is 248 words, with test counts, screenshot names and pixel values. Nothing above it says "it works".
- **The same result is told several times.** In `user-workspace-settings`, one known gap appears in the phase result, under Follow-ups, and under As built.
- **The checker adds to the noise.** It reports an error when a rule number lacks its short name. It never reports a missing summary.

### Real examples, rewritten

| In BoardCraft today | Plain version |
| --- | --- |
| "SL1 (settings files) is split, because only its desktop user file needs a person. That phase is numbered 1.2 and runs last, so its sign-off holds nothing up." | You only need to check the settings file in the desktop app. That part is built last, so nothing waits for you. |
| "SL2 (merged settings), without loading or watching the user file" | Combines the settings from all sources. Your personal settings file comes in a later phase. |
| "**Tier reason:** High — load order and tab lifecycle decide the view, and both file hosts change together." | **Difficulty:** high. What you see depends on what loads first, and the browser and desktop versions must change together. |
| "Pre-code Lands in: `.env.example` did not yet contain `BOARDCRAFT_PROJECT_PATH`; this phase added that key" | Added the project folder setting to `.env.example`. |
| "Adding an empty folder (later). A folder dropped from outside is copied. See G6 (drop from outside)." | Adding an empty folder comes later. Dropping in a folder from outside is included, and copies it. |
| "Tech promote and phase promote both use the same propose → wait → write shape (soft-promote confirm when open questions remain)." | Before writing the technical spec or the plan, the agent shows you a proposal and waits. If questions are still open, it asks whether to go on anyway. |

The 248-word result in `box-model-editor` could start like this:

> - **It works.** You can set size, spacing and position directly in the diagram.
> - **Checked:** all 380 tests pass. An agent also tried all 14 checks on a copy of the sample game.
> - **Worth knowing:** an invalid length keeps the field open and shows an error.
> - **Needs you:** nothing.

The details can follow below, for the agent.

### What to change

**1.1 Start every plan and every result with a short plain summary.** A plan says what you get, what it needs from you, and what is left out. A result says whether it works, how it was checked, what is worth knowing, and what needs you. Limit each to five lines without labels or code names.

**1.2 Put the agent's details below the summary.** Use one heading, such as "Details for the agent". You can stop reading there.

**1.3 Extend the style guide.** Suggested text:

> Everything the user reads must make sense to someone who has never seen this workflow. This covers designs, summaries, questions and status messages. Use everyday words. Do not use the workflow's own terms. Say what you mean in a plain sentence, then put any reference in parentheses at the end.

Use the rewrites above as its examples. The guide's current "good" example contains a code name and two rule numbers (`writing-style.md:80`).

**1.4 Write the sentence first, then the reference in parentheses.** The test is simple: delete everything in parentheses, and the sentence must still tell you what happens.

| In BoardCraft today | Sentence first |
| --- | --- |
| "G3 (per-axis size)", as a line in "Covers" | Width and height can each have their own size mode (G3). |
| "The name is already in use. G3 (rename) explains it in the dialog." | If the name is already in use, the rename dialog says so (G3). |

- **Use it in every file,** and in chat. "Covers" gets one plain line per item.
- **Drop the short name inside the parentheses.** The sentence already says it. The short name stays in the heading where the label is defined.
- **Link the reference** when it points to another file.
- **Leave out references nobody needs to look up.**
- **Change the checker first.** Today it reports "(G3)" as an error, and it uses the short names to check that every goal is covered.

**1.5 Say each result once.** Keep it in the phase. Follow-ups and As built should link to it, not repeat it.

**1.6 Rename what you see, and remove what nobody uses.** Some of these sections disappear if you also simplify the templates ([section 4](#4-simpler-templates)).

| Today | Suggested |
| --- | --- |
| Close: automated / human | Needs you: no / yes |
| Gates, Check, Done when | Checks (one list) |
| Close-out | Result |
| Tier | Difficulty |
| Pre-flight | Questions before we start |
| Ask-before | Ask me before |
| Awaiting sign-off | Waiting for you |
| Covers | Delivers |
| Lands in | File |
| Promote to tech specs | Write the technical spec |
| Promote to implementation phases | Plan the work |
| Combinable with, Ran while awaiting | Remove, or show only when used |
| Tracker phase, work item, tracker link, epic | Show only when a tracker or an epic is used |

**1.7 Let the checker warn about reading problems.** It can flag a missing summary, paragraphs over about 80 words, and labels outside parentheses. Start with warnings, so existing folders do not fail.

**1.8 Add an outsider read.** The final re-read asks whether a developer could build it (`design-quality.md:19`). Add one question: would someone outside the project understand the design and the summaries? This costs you no extra step.

## 2. Less human in the loop

### Where it stops today

This is the best case in the rules: a clear request, no open questions, no screens, one phase.

| # | Stop | Rule | Suggestion |
| --- | --- | --- | --- |
| 1 | Choose step-by-step or auto-continue | `create-spec.md:192` | Make it a project setting |
| 2 | Approve the design in chat | `create-spec.md:207` | **Keep: the one approval** |
| 3 | Review the design file | `create-spec.md:377` | Drop, same content as 2 |
| 4 | Approve the shape of the technical spec | `tech-specs.md:65` | Drop |
| 5 | Review the technical spec | `tech-specs.md:214` | Drop, an agent reviews it |
| 6 | Approve the list of phases | `plan.md:41` | Drop, show it in the summary |
| 7 | Ask to start building | `SKILL.md:113` | Covered by the approval |
| 8 | Ask to archive | `SKILL.md:91` | Automatic when nothing is missing |
| 9 | Confirm the archive | `implement.md:288` | Automatic when nothing is missing |

Auto-continue removes stops 2 to 6. But it is forgotten after each session, any open question ends it, and it never builds or archives. It also skips the design approval, which is the stop worth keeping.

### What BoardCraft shows

- **Questions before the work starts are worth it.** BoardCraft's plans hold 32 such questions, most of them about new dependencies, commands and accounts. They were asked up front, so most work could run without waiting. Keep this part.
- **Many questions were repeats.** See [section 5](#5-stop-losing-what-you-learn).
- **No rejected human check is recorded.** The finished features had 32 checks for a person. One was not run, because there was no second Google account, and tests covered it instead. The rest were accepted, often in one go ("all good"). You may have found problems that were never written down, so treat this as a hint, not proof.
- **Agents can do some of those checks.** In `user-workspace-settings`, a person accepted two checks. An agent then ran both in the real desktop app the same day.
- **The agent review finds real faults.** In `file-editors` it found that switching project during a save could go wrong. In `user-workspace-settings` it found that the file list could appear before the settings were read. Keep this review.

### What to change

**2.1 One approval, then run to the end.** You approve a short summary of the design and answer the questions before the work starts. That covers the technical spec, the plan, the build and the archive.

**2.2 Ask everything in one message.** Each question comes with a suggested answer. You reply "go" to accept them all, or correct the ones you disagree with. Today the rule is one question per message (`create-spec.md:150`).

**2.3 Stop only for questions that matter.** Ask if the answer changes what users get, or is costly to undo. Otherwise the agent picks the sensible option, writes it down as an assumption, and continues.

**2.4 Always ask about a short list of risks:**

- sign-in, permissions, secrets and outside accounts
- stored data, migrations, and deleting or overwriting your files
- changes to something other systems depend on
- a new dependency, unless you approved it with the design
- commits, branches and pull requests, as today

**2.5 Ask a person only for what an agent cannot check.** Examples are a real sign-in, a second device, or whether something looks right. If a person is needed, give one short list of things to try, at the end.

**2.6 End with one message.** It says what changed, how it was checked, what was assumed, and what is worth a look.

**2.7 Add a project setting.** For example `Check with me: every step | design only | risky work only`, with "design only" as the default. You can override it in any request.

**What this would mean for three BoardCraft features:**

| Feature | You would be asked |
| --- | --- |
| `box-model-editor` | To approve the design. Nothing else was needed |
| `sheet-files` | To approve the design, the new dependencies and the Google account setup. At the end, to try the sign-in |
| `explorer-file-actions` | To approve the design, the trash dependency and the build command. At the end, to try deleting and dropping files on a Mac |

**The trade-off:** a wrong assumption is found later than today. The agent review and the tests reduce that risk, but do not remove it.

## 3. A light route

### What BoardCraft shows

- **Large features are in proportion.** The Visual editor has about 10,600 lines of code and 3,400 lines of tests from one commit. Its specs hold about 15,400 words. That is a fair price.
- **Small features pay the same entry fee.** `studio-chrome` was a first screen with dummy content. Its spec added 1,072 lines, and its code 978.
- **Small work seems to avoid the workflow.** No spec is under 5,000 words. Small items wait in [`ideas.md`](https://github.com/Funder75/boardcraft/blob/main/spec_docs/ideas.md), or are fixed in commits named "fixes" with no record of what was wrong.
- **The planning step was skipped once.** The [`rotate-and-appearance`](https://github.com/Funder75/boardcraft/tree/main/spec_docs/rotate-and-appearance) spec was saved on 31 December at 09:11 UTC. The feature was saved 43 minutes later, with about 4,000 lines of code and tests and no phases. So a good technical spec can be enough.
- **But nothing recorded that it was built.** The folder still says it is waiting for a plan. It has no result and is not archived.
- **"Small" can be misleading.** `explorer-file-actions` began as four bullets under "small stuff". It now has 9 goals, 4 phases, 28 checks and about 13,800 words, with no code yet. A full spec is right for deleting and overwriting files. It is not needed for "Reveal in Finder".
- **Difficulty levels hardly separate anything.** Of 30 phases, 26 are High, 4 are Medium and none are Low. A yes or no, "needs extra care", would say as much.

### What to change

**3.1 Four sizes, chosen by the agent and stated in one line.** You can always overrule it.

| Size | When | What you get |
| --- | --- | --- |
| No spec | The change fits in a sentence or two | The change itself |
| Small | One visible result, follows an existing pattern, nothing on the risk list | One page |
| Medium | Real design choices, but one session can build it | Design, technical spec and result. No phases |
| Large | Several sessions, or parts that must be checked separately | Today's documents, with fewer stops |

An earlier "lite" mode was removed from the skill. It asked you to pick a size, and it did not reduce the reading. This version avoids both.

**3.2 One page for small work.** This uses a real item from `ideas.md`. The cause is not investigated here, so the agent would fill in the files after reading the code.

```markdown
# The selection frame keeps the right size after resizing

**What changes:** When you resize a layer and let go, the frame around it
matches the layer. Today the frame jumps to a wrong size, while the layer
itself is correct.
**Why:** It looks as if the resize failed.

**Checks**
- [ ] After a resize, the frame matches the layer.
- [ ] The same holds for a rotated layer, and at any zoom level.
- [ ] Undo brings back both the layer and the frame.

**Not included:** changing how resizing or snapping works.
**Assumption:** the wrong size is a display fault, and saved files are correct.
**Files:** the canvas and its selection frame in `apps/studio/src/visual-editor/`.
**Needs you:** no

**Result:** (filled in after the work)
```

**3.3 Offer to split a mixed list.** The agent can build the harmless parts of a list as small work and write a full spec for the risky ones. For the explorer, "Reveal in Finder" and "Open as text" could go first. Delete, move and overwrite get the full spec.

**3.4 Grow only when needed.** If the work turns out bigger or riskier, the agent stops, says why, and uses the page as the start of a design.

**3.5 Do not require one check per journey step.** The plan step calls every unchecked step a gap (`plan.md:117`). In `box-model-editor`, this gives four almost identical checks: select the title, the badge, the box and the footer, and see that the same panel opens. One check is enough.

**3.6 Notice work that is already built.** When asked what is next, the agent should check whether the files and functions named in the technical spec exist. If they do, it offers to write the result and archive.

## 4. Simpler templates

### What BoardCraft shows

- **The plan file is mostly about checking.** Each phase has five sections for it: Test plan, Acceptance scenarios, Done when, Gates and Close-out. Together they hold 71% of the words.
- **The best summary comes last.** "As built" says in about 60 to 470 words what was delivered. It comes after 1,500 to 7,300 words of plan and evidence.
- **Empty fields are filled in anyway.** The technical specs say "n/a" 244 times. "Flags: n/a" alone appears 54 times.
- **No technical spec lists its files in one place.** They are spread over 12 to 54 "Lands in" lines per spec.
- **The templates are mostly instructions.** 72% of the words in the four spec templates are hidden notes to the agent. None contains a finished example to copy.
- **The designs need the least work.** They do repeat some facts. In `explorer-file-actions`, "a move never replaces a file" is a goal, a journey note and a decision, and the technical spec repeats it.

### What to change

**4.1 Put status and result at the top of the plan file.**

```markdown
# Title
**Status:** building phase 2 of 3
**Needs you:** no
**Read more:** design, technical spec

## Result            filled in when finished: what was delivered, and what differs from the design
## Phases            name, status, needs you. Add a column only when it is used
## Phase 1: name
What exists when this phase is done, and what it leaves alone.
### Checks
### Details for the agent
```

**4.2 Turn the five check sections into one list.** Each check is one line, and its result is added to that line. This check from `studio-chrome` is written in three places today:

> - **Scenario:** "Closing the last tab shows the empty prompt", with five more lines for the journey, who checks it, and Given, When and Then
> - **Gates:** a table row with the check number, who checks it, and the evidence
> - **Close-out:** "A1.3 empty copy No file open / Open a file from the project explorer."

With one list, it becomes:

> - [x] Closing the last tab shows "No file open". **Checked by:** an agent, in the browser.

Write long evidence only when a check fails or a person has to judge it. Tests that the agent must write can stay as a short list under "Details for the agent".

**4.3 Open the technical spec with an overview.** Give the approach in three to five sentences, then list the files for each part once. Leave out every field that would say "n/a".

**4.4 Trim the design lightly.** Move questions that need your answer to the top. Merge Constraints, Concerns and Notes into "Worth knowing". Explain a word where it is used, instead of in a glossary. Keep a decision only if there was a real alternative. Keep goals and journeys, because they read well.

**4.5 Give bugfixes their own short template.** What happens now, what should happen, what must stay the same, the cause, and how it is checked. Today, features and bugfixes share one template.

**4.6 Replace most hidden notes with one finished example.** Keep one short hint per section. Agents copy what they see, so a good example teaches more than a page of rules. The `rotate-and-appearance` design is a good starting point.

**4.7 Let the small page grow into the full design.** Use the same headings in both, so the agent adds sections and never has to rewrite.

**What to be careful with:** the checker looks for today's headings by name. The templates, the checker and the update step for existing folders must change together.

## 5. Stop losing what you learn

### What happens today

| What was learned | What happened next |
| --- | --- |
| **The main build command builds the studio twice, and the two can block each other.** Noted on 22 December in `file-editors`. | It was archived with the spec. On 31 December the command failed three times and blocked `user-workspace-settings` until the author approved a replacement. The next spec asked for approval again. It is still the default for High in the [project settings](https://github.com/Funder75/boardcraft/blob/main/spec_docs/README.md). |
| **Starting the desktop app is an approved command.** | First approved for `desktop-studio`, and listed in the project's `AGENTS.md` from 22 December. `multi-window` and `visual-layout-editor` asked again after that. The skill only looks in its own settings, where the command is still missing. |
| **Opening the project menu logs a warning.** Noted on 20 December in `studio-chrome` for "a later slice". | The same warning was later pasted by hand into `ideas.md`. |
| **Screenshots prove that checks passed.** | They are not in the repo. 8 of the 10 finished specs refer to temporary or personal folders instead. |
| **A spec is finished and archived.** | Two active specs still describe `user-workspace-settings` as active, at its old address. `visual-layout-editor` has a link that broke when it was archived. |

The phase results hold about 50 follow-up notes. Some are settled by now, but nothing shows which. `implement.md:274` tells agents not to read other archived folders, so these notes are hard to find again.

### What to change

**5.1 Keep one open list per project.** When a spec is archived, move each open follow-up to that list, or drop it with a reason. In BoardCraft, `ideas.md` already plays this role.

**5.2 Remember an approval.** When you approve a command that will be needed again, save it in the project settings. Look in the project's main instructions too before asking.

**5.3 Fix a default that failed.** When a build or test command is replaced in one spec, offer to change the project default at the same time.

**5.4 Ask one question at the end.** "Should the project settings change because of this?" The agent suggests the answer. This idea is already in this repo's `todos.md`, and BoardCraft shows that it is worth doing.

**5.5 Keep evidence that lasts.** Save the few important screenshots in the spec folder. Otherwise describe what was seen, without a file name.

**5.6 Update links when a folder moves.** The checker could report broken links between specs.

## 6. Bugs and contradictions

I checked each of these again on the current version.

| Problem | Where | Fix |
| --- | --- | --- |
| **The goal check does nothing on some machines.** It should report goals that no phase delivers. The `mawk` 1.3.4 tool installed here does not understand the `{2,4}` pattern, so a test folder that should fail passes. | `scripts/validate:1151` | Replace `#{2,4}` with `###?#?`. I tried this on a copy: the test folder then fails as it should, and the other test results stay the same. |
| **New: the checker says a result is empty when it is not.** It only understands text on the same line as "Verified:". It reports 16 finished phases in 6 BoardCraft specs, and all 16 have results. | `scripts/validate:1408`, `:1415` | Accept a date after "Verified" and a list below it. I tried this on a copy: all 16 reports disappear, and the test folders give the same results. |
| **New: the checker does not run after the build or at archive.** It reports 67 problems in 9 of the 10 finished specs. 16 are the false ones above. 50 are rule numbers without a short name, all in the plan and results file. | `implement.md` | Run it before archiving. Fix the false reports first. |
| **The technical spec step never runs the checker.** | `tech-specs.md` | Run it, as the create and plan steps do. |
| **The checker reports ordinary text as a mistake.** A sentence such as "the form has questions Q1 and Q2" in a technical spec gives two errors. | `scripts/validate` | Stop checking plain `Q` numbers outside the plan file. |
| **Two rules disagree about a skipped technical spec.** One says stop. The other says continue at low difficulty. | `implement.md:11`, `:33` | Remove the second. |
| **Two rules disagree about phase details.** One forbids repeating the "Close" value in a phase. The other checks that both copies match. | `plan.md:109`, `design-quality.md:67` | Remove the second. |
| **Old names remain.** "Non-goals" and "deliverables" are still used after being replaced. | `design-quality.md:106`, `:120` | Use the current names. |
| **Help points to a list that users cannot find.** The README template copies the same reference into every project, including BoardCraft. | `SKILL.md:60`, `templates/spec-docs-readme.md:49` | List the commands there. |

## 7. Smaller inconveniences

- **The project README goes stale.** BoardCraft's copy names commands such as `/spec_promote`, which are now spelled `/spec-promote`. It also explains old file types the project never used. Keep only the project's own settings in the copy, and link to the rest.
- **The instructions are very long.** A full run from idea to archive points the agent at about 43,000 words, if it reads each file in full. That makes rules easier to miss.
- **The instructions carry rule numbers nobody can look up.** About 700 references come from old specs for this skill. Of 67 labels, 43 have more than one meaning. Keep the sentence and drop the label.
- **Some instructions are walls of text.** The longest paragraph is 327 words (`implement.md:164`). The style guide's own limit is four sentences.
- **Locked designs changed anyway.** The `visual-layout-editor` design was unlocked and changed the same day it was written. Lock it when the build starts, not when the technical spec does.
- **Phase numbers should follow the build order.** `user-workspace-settings` runs in the order 1.1, 2, 3, 1.2.
- **Setup is a 13-question interview.** The agent could read the repo, propose all the answers, and ask you to confirm once.

## 8. Suggested order

[Pull request 15](https://github.com/Funder75/spec-skill-set/pull/15) is still open and edits many of the same files. Merge or close it first.

| Step | What | Size | Result for you |
| --- | --- | --- | --- |
| 1 | Checker faults and contradictions (section 6) | Small | Checks you can trust |
| 2 | Remember approvals, one open list, fix failed defaults (5.1 to 5.4) | Small | No repeated questions, no lost findings |
| 3 | Plain summaries, sentences before labels, and the outsider read (1.1 to 1.5, 1.8) | Small | You can read a plan or a result in a minute |
| 4 | One approval, grouped questions, final message (section 2) | Medium | One planned stop, plus real risks |
| 5 | Small and medium routes (section 3) | Medium | Less paperwork for small work |
| 6 | Simpler templates, new headings, reading warnings (section 4, 1.6, 1.7) | Large | Shorter documents, with what you need first |
| 7 | Shorter instructions and README (section 7) | Large | More reliable agents |

Steps 5 and 6 change the file format, so existing folders need an update step. Do them together if you can.

**You can already fix one thing in BoardCraft:** change the High build command in its project settings, and add the command that starts the desktop app. That stops two of the repeated questions without any change to the skill.

**How to tell it worked:** build two BoardCraft items with the new version, one small and one full. Count how often you were asked something. Then ask someone outside the project to explain the plan and the result back to you.

## 9. Decisions for you

1. **May one approval cover the build and the archive?** The skill was deliberately designed to stop before both. I recommend yes, with the risk list as the safeguard.
2. **May the agent settle minor questions itself?** I recommend yes, with every assumption shown in the final message.
3. **May the agent save approved commands in the project settings?** I recommend yes, and that it tells you each time.
4. **May work that fits one session skip the phases?** I recommend yes. `rotate-and-appearance` shows it can work, but a result must be written.
5. **May small work skip the technical spec?** I recommend yes, unless it touches the risk list.
6. **Should open follow-ups live in `ideas.md`, or in a separate list?** I recommend one list. Two lists go stale.
7. **May checks, evidence and results become one list?** The template says to keep them separate, without giving a reason. I recommend yes.

## How I did this

I read the main skill files, templates and guides, and parts of the checker. In BoardCraft I read the specs, the project settings, the ideas list and the commit history. I ran the checker on all 12 BoardCraft specs and on the test folders. I tried the two checker fixes on copies.

- **The stop count comes from the rules**, not from watching a live run. BoardCraft only shows what was written down. Chat questions and unrecorded problems are not visible.
- **The reading percentages are estimates.** They use my own short list of workflow terms, and leave out headings, tables and code blocks. The first version used a longer list, so its 48% to 63% cannot be compared directly. I measured its specs again with the new list for the comparison above.
- **BoardCraft is one project by one author.** Another project, especially one with a tracker or several people, could look different. Nothing here tests the tracker, epic or multi-package parts.
- **I did not build or run BoardCraft.** Statements about test results come from its specs.
