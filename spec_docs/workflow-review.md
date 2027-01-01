# Spec workflow review

A review of the templates, guides and stage files on `main` at `206a0e8`. It covers four questions: why the specs are hard to read, how to involve you less, how to handle small features, and how to simplify the templates. This is a report only. Nothing in the skill has changed. File references are relative to `skills/spec/` or its `stages/` folder unless a longer path is given.

## Summary

1. **The specs are hard to read because of their words, not their length.** Sentences are already short. But in the last three design documents, about half to two thirds of sentences contain a rule number, a code name or a word only this workflow uses. No rule forbids that, and nothing checks for it. Many sentences also point to a goal or rule by its label, so you must remember what the label means.
2. **The simplest possible feature stops for you nine times.** Several stops ask you to approve the same thing twice. One approval is enough for ordinary work.
3. **There is no small-feature route.** Every folder gets a design, a technical spec and a phase plan. One recent pull request was 55% spec text, another 78%.
4. **The templates ask for the same facts several times.** One fact can appear in five sections of a design. The design can go from 13 sections to seven, and the five check sections in each phase can become one list.
5. **One of the automatic checks silently does nothing on some machines.** This is a real bug with a one-line fix. See [Bugs and contradictions](#5-bugs-and-contradictions).

**My recommendation:** fix the bugs, then the wording, then reduce the stops, then add a one-page small spec and simplify the templates around it. The wording fix comes early because every later change produces more text.

## 1. More readable specs

### What I measured

"Insider words" are terms such as *promote*, *gate*, *emit*, *hop*, *runway*, *halt* and *close-out*.

| Design document | Average sentence | Sentences over 25 words | Sentences with a rule number, code name or insider word |
| --- | --- | --- | --- |
| `auto-spec-continue` | 14 words | 5% | 63% |
| `spec-action-skills` | 10 words | 0% | 63% |
| `generic-tracker-support` | 11 words | 2% | 48% |

The matching technical specs score 69% to 88%. The style guide says the design is for "a non-technical stakeholder", so these numbers miss its own goal.

### References you have to remember

The specs often use a label in place of an explanation. "Chaining follows G2 (resume anywhere)" only makes sense if you remember what G2 says. The short name is a hint, not an explanation.

- **There are many to remember.** The `auto-spec-continue` folder defines 30 labels across its design and technical spec. The three recent specs refer to such labels more than 200 times, not counting headings.
- **Some lists are only labels.** The first phase of `auto-spec-continue` describes what it delivers as 17 labels with short names. To learn what the phase does, you have to look them up in two other files.
- **The checker rejects the better style.** The `generic-tracker-support` design has six references where a plain sentence comes first and the label follows in parentheses, such as "(D3)". The checker reports all six as errors, because the short name is missing.

### Why it happens

- **The guide limits length, not vocabulary.** `writing-style.md` covers sentence length, tables and rule numbers. Its only word-choice rules are to spell out abbreviations, put meaning before code names, and name problems plainly.
- **The writer copies what it has just read.** Before writing a design, the agent is pointed at up to 19,000 words of dense instructions. The guide says "do not copy its density", but that is one line against 19,000 words.
- **The instructions are full of rule numbers nobody can look up.** The skill cites labels such as `R3 (path identity)` 666 times. They come from this repo's old specs, most of which are deleted. Of the 68 labels, 41 have more than one meaning. `R3` alone means 14 different things.
- **The rules ask for a label, not an explanation.** The style guide accepts a reference as soon as it has its short name (`writing-style.md:40`). It also says to state each fact in one place and refer to it elsewhere (`writing-style.md:49-50`). It never says the sentence must make sense without the reference.
- **The checker enforces the noise.** It reports an error when a rule number lacks its short name. It never reports jargon, long sentences or missing explanations.
- **Nobody reads as an outsider.** The final re-read asks whether a developer could build it (`design-quality.md:19`). It does not ask whether a product owner would understand it.
- **Chat is not covered.** The guide applies to documents and audit reports only (`writing-style.md:3`). Questions and status messages to you have no plain-language rule.

### Real examples, rewritten

| Today | Plain version |
| --- | --- |
| "Soft-promote-confirm that would proceed while open questions remain is NOT used under auto-continue — list the questions and halt (G3 (open questions stop) wins over soft-promote-past-Qs)." | If a question is still open, the run stops and shows it to you. |
| "…withhold the offer — do not arm a runway that G3 (open questions stop) would halt immediately." | The audit does not offer to carry on, because the run would stop again straight away. |
| "The schema version goes up. A schema hop in the update stage renames the keys in active folders." | Existing folders use the old field names. Running `/spec update` renames them for you. |
| "Selective writes, the reference gate, pending-marker repair, and the archive gate work as they do today." | Everything the Linear sync does today keeps working the same way. |
| "Bounds no longer forbid these peers as 'one skill only.'" | The main skill now allows these shortcuts. |

### What to change

**1.1 Add a vocabulary rule to the style guide.** Suggested text:

> Write for someone who has never seen this workflow. Use everyday words. If a term is not known outside this project, replace it or explain it in the same sentence. Never use the workflow's own terms in a design or in chat. Say what you mean in a plain sentence, then put any reference in parentheses at the end. This also applies to questions and status messages.

Add the five rewrites above as examples. The guide's current "good" example still contains a code name and two rule numbers.

**1.2 Write the sentence first, then the reference in parentheses.** A reference shows where to read more. It never carries the meaning. The test is simple: delete everything in parentheses, and the sentence must still tell you what happens.

| Today | Plain sentence, then the reference |
| --- | --- |
| "On accept, chaining follows G2 (resume anywhere) from the folder's current stage." | If you accept, the run carries on from the stage the folder has reached (G2). |
| "Value rule: `Shared/R1 (tracker values)`." | The answer must be Linear, Azure DevOps or None (Shared/R1). |
| "A peer is missing from the list — G1 (peer discovery) fails.", as something that can go wrong | A step's command is missing from the list (G1). |
| "SL1/R2 (careful asks)", as a line in a phase's "Covers" list | Ask only the questions the design still needs answered (SL1/R2). |

- **Use it everywhere:** designs, technical specs, phase plans, audit reports and chat. "Covers" lists follow it too, with one plain line per item.
- **Name the file when the reference points to another one,** and make it a link: ([G2 in the design](./example.design.md)).
- **Drop the short name inside the parentheses.** The sentence already says it. The short name stays in the heading where the label is defined.
- **Leave out references that don't help.** If nobody would need to look it up, the sentence is enough.
- **Keep the full rule in one place.** A plain half-sentence about a rule is not a copy of it. The style guide should say so, or agents will go back to bare labels.
- **Update the checker.** It should accept "(G2)" and warn when a label stands outside parentheses. Headings are the exception. The check that every goal is covered also looks for short names, so it must change before the "Covers" lists do.

**1.3 Rename the headings people see.** Some of these sections disappear if you also simplify the templates ([section 4](#4-simpler-templates)). The plain names apply to whatever stays.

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
| Combinable with | Can be done together with |
| Ran while awaiting | Work done while waiting for you |
| Promote to tech specs | Write the technical spec |
| Promote to implementation phases | Plan the work |

**1.4 Add an outsider read before you see anything.** A fresh agent gets only the design. It lists every word or sentence it would have to ask about, and the writer fixes them. This costs you no extra step.

**1.5 Let the checker warn about readability.** It can flag sentences over 25 words, labels outside parentheses, words from a banned list, and unexplained abbreviations. Start with warnings, so existing folders do not fail.

**1.6 Remove the dead rule numbers from the skill.** Most point to specs that are gone, so keep the sentence and drop the label. Where a label still leads somewhere, use the form in 1.2. This makes the instructions shorter and removes the style the agent is copying.

## 2. Less human in the loop

### Where it stops today

This is the best case: a clear request, no open questions, no screens, no tracker, one phase.

| # | Stop | Rule | Suggestion |
| --- | --- | --- | --- |
| 1 | Choose step-by-step or auto-continue | `create-spec.md:192` | Make it a project setting |
| 2 | Approve the design in chat | `create-spec.md:207` | **Keep: the one approval** |
| 3 | Review the design file, then ask to go on | `create-spec.md:377` | Drop, you have just approved the same content in chat |
| 4 | Approve the shape of the technical spec | `tech-specs.md:65` | Drop |
| 5 | Review the technical spec, then ask to go on | `tech-specs.md:214` | Drop, an agent reviews it |
| 6 | Approve the list of phases | `plan.md:41` | Drop |
| 7 | Ask to start building | `SKILL.md:92` | Covered by the approval |
| 8 | Ask to archive | `implement.md:265` | Automatic when nothing is missing |
| 9 | Confirm the archive | `implement.md:265` | Automatic when nothing is missing |

Real requests add more. Create must ask about scope, exclusions, folder name and storage unless you already covered them, one question per message (`create-spec.md:139`, `:150`). A choice of approach and a wireframe offer can add two more.

Auto-continue already removes the approvals for the design, technical spec and phases (stops 2 to 6), but it has five limits:

- It is off by default and forgotten after each session.
- Any open question ends it, however minor (`stage-detection.md:16`).
- After you answer, you must switch it on again (`SKILL.md:92`).
- It stops before building and never archives.
- It skips the design approval, which is the one stop worth keeping.

### What to change

**2.1 One approval, then run to the end.** You approve a short summary of the design. That covers the technical spec, the plan, the build and the archive.

**2.2 Ask everything in one message.** Each question comes with a suggested answer. You reply "go" to accept them all, or correct the ones you disagree with. The folder name is chosen for you.

**2.3 Stop only for questions that matter.** If the answer would change what users get, or would be costly to undo, ask. Otherwise pick the sensible option, write it down as an assumption, and continue. After an answer, the run resumes by itself.

**2.4 Always stop for a short list of risks:**

- sign-in, permissions or secrets
- stored data or migrations
- deleting data, or anything hard to undo
- changes to something other systems depend on
- a new dependency, unless you approved it with the design
- commits, branches and pull requests, as today

**2.5 End with one message.** It says what changed, how it was checked, what was assumed, and what is worth a look. This replaces the separate reviews along the way.

**2.6 Add a project setting.** For example `Check with me: every step | design only | risky work only`, with "design only" as the default. You can override it in any request.

**2.7 Replace five fields with one.** Close, Check, Gates owner, Pre-flight and Ask-before all describe whether a person is needed. One "Needs you" line per phase, with the reason, says the same.

**The trade-off:** a wrong assumption is found later than today. Keep the agent review after each phase, the re-read of the documents, and the tests. Those catch mistakes without waiting for you.

## 3. A small-feature route

### The problem in numbers

- **The shortcut commands (pull request 12).** The three spec files hold about 5,000 words. The 13 short command files they describe hold about 1,600. Spec text was 592 of 1,084 added lines.
- **Auto-continue (pull request 11).** Spec text was 671 of 863 added lines.
- **Repetition.** In the shortcut commands spec, each acceptance check is written three times: as a scenario, in Gates, and in Close-out.

Create cannot suggest skipping the folder (`create-spec.md:121`), and the technical spec is always written (`tech-specs.md:33`).

### This was tried before

A "lite" mode existed until the December overhaul (pull request 10). The repo's own review of it said: "Lite shortens gates, not reading." It also asked you to pick a size. A new version should avoid both mistakes: **one file, one page, and the agent picks the size.**

### What to change

**3.1 Three sizes, chosen by the agent and stated in one line.** You can always overrule it.

| Size | When | What you get |
| --- | --- | --- |
| No spec | The change fits in a sentence or two | The change itself |
| Small | All of the conditions below hold | One page, one approval |
| Full | Anything else | Today's documents, with fewer stops |

A feature is small when it has one visible result, follows an existing pattern, needs no real design choice, touches nothing on the risk list, and fits in one session.

**3.2 One file with a hard limit of one page.** The shortcut commands could have looked like this:

```markdown
# A separate command for each step

**What changes:** You can start each step with its own command, such as
`/spec-implement`. Today you type `/spec` and describe the step.
**Why:** The steps are hard to discover, and it takes more typing.

**Done when**
- [ ] Every step has its own command in the command list.
- [ ] Each command does exactly what `/spec` does for that step.
- [ ] `/spec` still works as before.

**Not included:** renaming the product, or changing what any step does.
**Assumption:** command names start with `spec`. Tell me if you want another prefix.
**Files:** one short file per command in `skills/`, plus the install script and its tests.
**Needs you:** no

**Result:** (filled in after the work: what changed and how it was checked)
```

**3.3 Grow only when needed.** If the work turns out bigger or riskier, the agent stops, says why, and uses the page as the start of a full design.

**3.4 Shorten the full route too.** [Section 4](#4-simpler-templates) shows how.

## 4. Simpler templates

### What is wrong with the outline

- **The same fact is told many times.** In the `generic-tracker-support` design, "blockers are skipped on Azure DevOps" appears five times: under a goal, in two journeys, as a concern and as a decision. The technical spec says it three more times. The template asks for this, because goals, journeys, concerns and decisions all describe the same behaviour.
- **What needs your answer comes late.** Open questions are the tenth of 13 sections in the design template. Decisions come twelfth.
- **The main file is mostly a record of checks.** In the two finished specs, 71% and 76% of its words are about checking. Each phase spreads that over five sections: Test plan, Acceptance scenarios, Done when, Gates and Close-out.
- **The best summary is at the very end.** "As built" says in about 80 words what was delivered. It comes after roughly 2,000 words of plan and evidence.
- **Empty fields are filled in anyway.** In both finished specs, "Combinable with" and "Tracker phase" are empty for every phase. Each command description has 10 fixed fields, and in the two real examples four and five of them say "n/a".
- **The technical spec never lists its files in one place.** They are spread over 12 to 24 "Lands in" lines, usually one per rule.
- **Feature and bugfix share one template.** It has two sections with nearly the same name, and notes on which one to delete.
- **The templates are mostly instructions.** 72% of the words in the four spec templates are hidden notes to the agent, full of rule numbers. None contains a finished example to copy.

### What to change

**4.1 Give each file one question to answer.**

| File | Question | Written for |
| --- | --- | --- |
| Design | What will change, and why? | You |
| Technical spec | How will it be built? | The developer or agent |
| Main file | Where are we, and how did it go? | Both |

**4.2 Cut the design from 13 sections to seven, with the important things first.**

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
| Goals and acceptance criteria | Done when |
| User journeys, Users and context | How it works |
| "Goes wrong when" and "Covers" in a journey | Done when, if it is a real requirement. Otherwise removed |
| Out of scope | Not included |
| Decisions | Choices made, but only when there was a real alternative |
| Constraints, Concerns, Notes | Worth knowing |
| Problem and current behaviour | The "Why" line, or Worth knowing |
| Glossary | Removed. Explain the word where it is used |

**4.3 Tell each fact once.** "Done when" holds what must be true. "How it works" only shows the order of events. "Choices made" only explains why. If a choice just repeats a goal, put the reason under the goal instead.

**4.4 Give bugfixes their own short template.** What happens now, what should happen, what must stay the same, the cause, and how we check it.

**4.5 Open the technical spec with an overview.** Start with the approach in three to five sentences. Then describe each part: what it does, its files listed once at the top, and its rules as plain bullets. Use a table only for real data, such as fields or error cases. Drop the extra "Rules" heading, the opening paragraph that is the same in every folder, and every field that would say "n/a".

**4.6 Put status and result at the top of the main file.**

```markdown
# Title
**Status:** building phase 2 of 3
**Needs you:** no
**Read more:** design, technical spec

## Result                  filled in when finished: what was delivered, and what differs from the design
## Phases                  name, status, needs you. Add a column only when it is used
## Phase 1: name
What exists when this phase is done, and what it leaves alone.
### Checks
```

**4.7 Turn the five check sections into one list.** Each check is one line, and the result is added to that line. Today this check is spread over three sections:

> - **Scenario:** "Given sibling peer folders next to `skills/spec` in a fixture checkout. When the sync script runs with destination omitted (dry-run ok), including custom source only. Then each peer with `SKILL.md` is listed for sync into…"
> - **Gates:** "A1.4 — User-skill sync discovers peers | automated | Passing tests under `tests/update-user-spec-skill/`"
> - **Close-out:** "**A1.4** automated evidence: `tests/update-user-spec-skill/run.sh` (destination-omitted dry-run peers + Agent Store siblings; custom source only; …)"

With one list, it becomes:

> - [x] The install script finds and copies every command folder. **Checked by:** automatic tests, 16 of 16 passed (`tests/update-user-spec-skill/run.sh`).

Write long evidence only when a check fails or a person has to judge it.

**4.8 Replace most hidden notes with an example.** Keep one short hint per section, and move the rules to the stage file that uses them. Ship one finished example, written in plain language, for each template. Agents copy what they see, so a good example teaches more than a page of rules.

**4.9 Let the small page be the start of the full design.** Both use the same headings: What changes, Why, Done when, Not included. When small work grows, the agent adds sections and never has to rewrite.

**What to be careful with:** the checker looks for today's headings by name, including Goals, Phases, Done when, Gates and Close-out. It also uses them to confirm that every goal is covered by a phase. The templates, the checker and the update step for existing folders must change together.

## 5. Bugs and contradictions

| Problem | Where | Fix |
| --- | --- | --- |
| **The goal check does nothing on some machines.** A test folder that should fail passes here. The `mawk` 1.3.4 tool installed here does not understand the `{2,4}` pattern. GitHub's own checks pass, so this stays hidden. | `scripts/validate:1151` | Replace `#{2,4}` with `###?#?`. I tried this on a copy: the test folder fails as it should, and all the `-ok` folders still pass. |
| **The technical spec step never runs the checker.** The active `generic-tracker-support` folder has 16 errors. | `stages/tech-specs.md` | Run it, as the create and plan steps do. |
| **The checker reports false errors.** Four of those 16 are interview questions named Q1, Q2 and Q8, not open questions. | `scripts/validate` | Stop checking plain `Q` numbers outside the main file. |
| **Two rules disagree about a skipped technical spec.** One says stop. The other says continue at low difficulty. | `implement.md:11`, `:33` | Remove the second. |
| **Two rules disagree about phase details.** One forbids repeating the "Close" value in a phase. The other checks that both copies match. | `implement.md:35`, `design-quality.md:67` | Remove the second. |
| **Old names remain.** "Non-goals" and "Deliverables" are still used after being replaced. | `design-quality.md:106`, `:120` | Use the current names. |
| **Links to places that moved or never shipped.** The bootstrap command points to a section that moved. Help points to an inventory in this repo's archive. The README template copies that reference into every project. | `skills/spec-bootstrap/SKILL.md:13`, `SKILL.md:39`, `templates/spec-docs-readme.md:49` | Point to the real location, or list the commands. |

## 6. Smaller inconveniences

- **The instructions are very long.** A full run from idea to finished code points the agent at about 42,000 words. That costs time and makes rules easier to miss.
- **About 7% of the text explains retired ideas.** Roughly 4,200 words say what not to do with old file names and modes. New work never meets them. Keep that in one file for old folders.
- **The same rules are repeated.** Where to look up project settings is explained in about ten places. Auto-continue is mentioned on 43 lines. State each once and link to it.
- **Some paragraphs are walls of text.** One in `stage-detection.md` is 252 words, and one in `SKILL.md` is 207. The style guide's own limit is four sentences.
- **A shared section sits in the wrong file.** Planning and building both need the project-settings lookup, which lives in the 7,600-word create file. Move it to its own short file.
- **Setup is a 13-question interview, one question at a time.** The agent could read the repo, propose all the answers, and ask you to confirm once.
- **Difficulty levels do nothing in this repo.** Low, Medium and High all run the same command. Allow a single "all" row.

## 7. Suggested order

[Pull request 15](https://github.com/Funder75/spec-skill-set/pull/15) edits many of the same files and does not fix the bugs above. Merge or close it first.

| Step | What | Size | Result for you |
| --- | --- | --- | --- |
| 1 | Bugs and contradictions (section 5) | Small | Checks you can trust |
| 2 | Vocabulary rule, plain sentences before references, outsider read, readability warnings (1.1, 1.2, 1.4, 1.5) | Small | Readable specs, without changing the file format |
| 3 | One approval, grouped questions, final message (section 2) | Medium | One planned stop instead of nine, plus any real risks |
| 4 | One-page small spec (section 3) | Medium | Small work stays small |
| 5 | Simpler templates, with the new headings, "Covers" lists in plain sentences, and "Needs you" (section 4, 1.2, 1.3, 2.7) | Large | Shorter documents, with what you need first |
| 6 | Remove rule numbers, history and repetition (1.6, section 6) | Large | Shorter, more reliable instructions |

The one-page spec and the simpler templates change the file format (steps 4 and 5), so existing folders need an update step. The `generic-tracker-support` spec already claims the next format version (3 to 4). Combine them, or agree who goes first.

**How to tell it worked:** rewrite one existing design with the new rules and give both versions to someone outside the project. Then run one small and one full feature, and count how often you were asked something.

## 8. Decisions for you

These suggestions reverse choices made earlier, so they need your agreement.

1. **May one approval cover the build and the archive?** Auto-continue was deliberately designed to stop before building. I recommend yes, with the risk list as the safeguard.
2. **May the agent settle minor questions itself?** Today any open question stops the run. I recommend yes, with every assumption shown in the final message.
3. **May a project setting keep this on?** It was limited to one session to avoid surprises. I recommend yes, because the setting is visible and easy to override.
4. **May small features skip the technical spec?** It is mandatory today. The reason was in an archived folder that is no longer in the repo, so check whether it still applies.
5. **May checks, evidence and results become one list?** The main file's template says to keep Gates and Close-out separate, without giving a reason. I recommend yes, because each check is now written three times.

## How I did this

I read the main skill files, templates, guides, short commands and recent specs, and parts of the checker script. I did not review two Linear files (`tracker-phases.md` and `link-document.md`). I ran the checker on every test folder and on three real specs.

- **The stop count comes from reading the rules**, not from watching a live run.
- **The insider-word list is my own**, about 50 words. Another list would give somewhat different percentages.
- **Reading totals assume whole files are read.** An agent that reads selectively will see less.
