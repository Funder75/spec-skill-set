# Loose ideas before creating actual specs

Ideas for before moving into specs.

Once promoted to a spec - we should remove it entirely from here.

## Small to-do's (or features that needs elaboration)

- We should take hard look at the .gate file after merging tech and ui docs into one file. Should change the way we work with progress and data for a spec? Modify, optimise or kill .gate file?
- Create update specs skill sub command: Add a skill version to specs gate, if lower than used, go through it and update to adhere to updated skill requirements. We may need a file that holds info on migration details (like renamed stuff etc)
- Open questions has a different meaning in design spec and todays open questions should be moved to the tech doc and new open questions in design should be redesigned
- Steer off the "one skill to rule them all" and go a into a direction of spec_promote, spec_implement, spec_bootstrap etc. - as this will give the user a clear view of possibilities as well as "auto spell" for less typing.
- Make if non-cursor compatible. Maybe even totally generic.
- Better collaboration tools
- Generic tracker support - not just linear (if possible). Also now we sometime refer to it as linear and other times as tracker. It should be "tracker"
- Check if a linear synced plan is updated if the phases are started from cursor ide / cursor cloud agents

## Create plan for mergun this branch into main

This branch contains a major overhaul of everything - with more to come in near future. We should not only create a change description and good change log, but also inform in the readme about theses changes and that are more to (Rebrand, non-cursor compat (claude code), generic tracker)

## Rebrand: **Gated** (product + slash prefix)

**Note:** Gate is not perfect. I think we need to associate more with: specification driven gated design to tech to implementaion

**Decision:** Product and plugin display name **Gated**. User-facing slash commands use the short prefix **`/gate-*`** (4 chars, autocomplete-friendly, aligns with `<slug>.gate.md` and gated design → tech → plan → implement → archive).

**Why:** Distinct from generic "Spec" and repo name `spec-skill-set`; matches core promises — explicit stage gates (#2) and human vs automated **Close** / sign-off (#6). Avoids crowded names (`Cadence`, `Spine`, `Brief`, `Helm`, crypto **Gate** skills).

**Direction (pairs with multi-command todo above):** Split the monolithic `/spec` skill into sibling skills under one plugin — e.g. `gate-explore`, `gate-create`, `gate-promote`, `gate-plan`, `gate-implement`, `gate-next`, `gate-archive`, `gate-audit`, `gate-linear-sync`, `gate-fill-conventions` (exact set TBD when promoted). Cursor skill ids: lowercase, kebab-case, hyphens only (no underscores).

**Promotion scope (draft):**

- `.cursor-plugin/plugin.json` — `displayName`, description, keywords; repo / marketplace id (e.g. `gated` vs keep GitHub repo name).
- `skills/` tree — rename or duplicate `spec` → `gate-*` skills; shared stages/templates/helpers stay one copy or a thin shared package (decide at spec time).
- README, CONTRIBUTING, install path (`/add-plugin …`), `scripts/update-user-spec-skill.sh`, fixtures and `validate` paths in docs.
- In-skill and README user copy: `/spec` → `/gate-*`; optional transitional alias doc for one release.
- `spec_docs/README.md` and templates — "invoke Gated" / "gate skills" where today says "spec skill"; **Project conventions** unchanged unless we rename the folder convention (default: keep `spec_docs/` path for compatibility).
- Search ecosystem before ship: not confused with Gate.com `gate-skills` (crypto MCP) — positioning line: "Gated — repo-canonical spec workflow for Cursor."

**Open before spec:**

- One release with `/spec` deprecated alias vs hard cut.
- Plugin repo rename on GitHub vs brand-only rename.
- Whether `disable-model-invocation` stays on all gate skills or only on routing skill.

Once promoted to a spec, remove this section from `todos.md`.

## `converge` before archive, plus an "As built" note

**Borrowed from:** Spec Kit `converge`, OpenSpec `sync`/`archive`, GSD `VERIFICATION.md`, and Superpowers' final whole-branch review.

Today, archive moves the folder once every phase is Done or Deferred. Nothing checks that the shipped code still satisfies every `G…` goal and `R…` rule. Nothing checks that the spec still describes what was built, after Close-out deviations have piled up.

- Add a **Converge** step to `stages/implement.md` › Archive, running before the move. It is a read-only pass over the goals, rules, and acceptance scenarios against the code and the Close-out records. The step has two outcomes:
  - **Converged.** No gaps were found, and archive proceeds.
  - **Gaps found.** Each gap is appended as a **Follow-ups** row, or as a new phase that is `Not started`. The step never edits code.
- Add a short **As built** section to `<slug>.spec.md` at archive. It lists binding deviations, things that ended up Deferred, and where the behaviour now lives in the code. This is the cheap, single-folder version of OpenSpec's living specs.
- Borrow GSD's `human_needed` rule. Any acceptance scenario that depends on runtime behaviour with no automated test is listed as unverified, and must have been accepted by a person.

**Fits the bounds:** this is part of an existing action, and the reuse of the analysis checklist keeps it to one skill. It is not a new pipeline. It also gives `analysis-checklist.md` › Spec drift a concrete trigger.

## `/spec status` across active folders

**Borrowed from:** GSD `STATE.md` and `/gsd-progress`, and the OpenSpec dashboard.

`/spec next` answers the question for one slug. Teams with several folders have no overview.

- Add a read-only **status** action. It lists each `spec_docs/<slug>/` with Progress, Depth, Kind, the active phase and its status, any Blocked reason, and pending human Gates rows. It never opens `archive/`.
- It is read-only and keeps no new state file. The plan stays the only status store, as required by R5 (plan body authority).

## Project principles and create-time convention options

**Borrowed from:** the Spec Kit constitution, Kiro steering, OpenSpec `config.yaml`, and BMAD's verified `AGENTS.md` block.

**Project conventions** already holds facts such as tracker and verify tiers, but nothing holds non-negotiables, and nothing tells create which extras to always include or offer.

- Add an optional **Principles** subsection to `templates/spec-docs-readme.md`, for example "no new runtime dependencies" or "every API change needs a contract test". Add a matching question to `fill-conventions.md`.
- `plan.md` › Ready to implement and the review packet then cite any principle a phase touches.
- In the same subsection, *point at* existing `AGENTS.md` or `.cursor/rules/` files instead of duplicating them.
- Also capture **create-time options** the interview should always include or offer (for example: docs on public interfaces; update `README.md` and related docs). Principles bind later reviews; options shape the create packet.

## Builder check on full-Depth specs

**Borrowed from:** the Superpowers brainstorming builder check.

Before asking for file review of a `full` spec, a fresh reader looks at it as the implementer would. Its questions are sorted into three piles:

- **Answered already:** written into the spec.
- **Minor:** settled by the agent and marked as its call.
- **Theirs:** asked in one batched message.

This catches the class of gap that the audit currently finds only after the fact.

**Bound conflict:** `SKILL.md` says create, promote, and audit **must not** spawn subagents. There are two ways to resolve it:

- Allow exactly one read-only builder-check subagent at `full` Depth.
- Do what Superpowers does when no subagent tool is available, and have the parent "read the document as that builder" as an extra self-review step.

The second option keeps the bound intact. This is the user's decision.

## Red flags and rationalisation tables

**Borrowed from:** Superpowers and Agent Skills.

Add short "Thought → Reality" tables to `implement.md` and `create-spec.md` for the few rules agents most often bend. Examples:

- "The worker said tests pass" → check the diff and the Close-out output.
- "This tiny edit doesn't need the review" → the review always runs.

Superpowers' own guidance says to use this form only for **discipline** failures, not for omissions. Add a table only where an eval (B1) shows a real violation, so the tables do not add bloat.

## Retrospective at archive

**Borrowed from:** BMAD retrospective and Superpowers finishing-a-branch.

After converge (above), ask one question: "Anything to add to **Project conventions**?" Examples are a missing verify command, a new hotspot, or a principle. If the answer is yes, route to `fill-conventions.md`. This makes each finished spec improve the next one.

