# Loose ideas before creating actual specs

Ideas for before moving into specs.

Once promoted to a spec - we should remove it entirely from here.

## Small to-do's (or features that needs elaboration)

- Steer off the "one skill to rule them all" and go a into a direction of spec_promote, spec_implement, spec_bootstrap etc. - as this will give the user a clear view of possibilities as well as "auto spell" for less typing.
- Stages in root doc, wait for * promote on all gates
- Better collaboration tools
- Generic tracker support - not just linear (if possible). Also now we sometime refer to it as linear and other times as tracker. It should be "tracker"
- Check if a linear synced plan is updated if the phases are started from cursor ide / cursor cloud agents
- Tracker frontmatter fields should be named so it is obvious they both are tracker fields (work_item and tracker_spec_url)
- Spec ids from epic should be named Spec* ([name of spec]) instead of just S*

## Agent-agnostic / non-Cursor hosts (Claude Code, Antigravity, etc.)

**Verdict:** The workflow core is already mostly host-agnostic. Cursor coupling is concentrated in packaging, install paths, a few IDE tools, and cloud/kickoff prose — not in `spec_docs/` itself. Direction: **core + adapters**, not a full rewrite. Treat `skills/spec/` stages/templates/validate as the portable product; Cursor plugin paths, AskQuestion, Cloud/`@Cursor`, and `~/.cursor` become one host adapter among several.

### What is Cursor-specific today

**Packaging & install (hard):**
- `.cursor-plugin/plugin.json` — Cursor plugin manifest
- README / CONTRIBUTING — `/add-plugin`, Marketplace, Cursor 2.5+, `~/.cursor/plugins/local/…`
- `scripts/update-user-spec-skill.sh` — defaults to `~/.cursor/skills/spec` + Agent Store under `~/Library/Application Support/Cursor/AgentStores/…`
- Local-dev recipe — `.cursor/skills/spec-local/` + Reload Window

**Discovery / invocation (medium):**
- Frontmatter `name: spec` + `disable-model-invocation: true` — Cursor skill metadata; other hosts use different loaders
- `/spec …` assumes Cursor slash-skill discovery; other agents often need “read this skill and run …” or host-specific wiring
- Docs still position this as “a Cursor plugin”

**Runtime assumptions in skill prose (soft; some already have fallbacks):**
- **AskQuestion** preferred in `SKILL.md` › Fixed-choice asks (chat A/B/C fallback exists)
- **Subagents** for serial implement + one review subagent (`stages/implement.md`, `design-quality.md`) — hosts without Task/subagents need a degraded “same-session / fresh chat” mode
- **Cursor Cloud Agent**, `@Cursor`, “do not auto-assign Cursor” — kickoff & env checklist (`~/.cursor` hooks)
- **Cursor Plan Mode YAML `todos`** — explicitly forbidden as a second status store (keep the rule; rename to host-neutral “do not use host todo frontmatter as status”)
- **`.cursor/rules/`** as a conventions pointer in fill-conventions — cite as “project agent rules” generically
- Linear MCP vs Cursor assign naming mixes product kickoff with MCP

**Already generic (keep as canon):** `skills/spec/stages/*`, templates, checklists, writing-style; `spec_docs/` layout / gates / Progress / Flow / phases; `skills/spec/scripts/validate`; tracker FKs in frontmatter; repo-as-canon.

### What it takes

1. **Split canon from host.** Portable skill body vs thin adapters for install path, invocation, and optional tools (structured questions, subagents, cloud runners). Keep `.cursor-plugin/` as the Cursor adapter; do not make every host pretend to be Cursor.
2. **Capability contract in the skill** (replace hard Cursor tool names):
   - Structured ask → AskQuestion *or* lettered chat
   - Fresh implementer → subagent *or* “open a new session with this phase brief”
   - Review pass → review subagent *or* same-session review with the same checklist
   - Cloud / remote runner → host-neutral “remote agent” + env checklist (user/global skill dirs may be absent)
   - Kickoff assign → “tracker assign to coding agent” instead of `@Cursor`
3. **Packaging per target:** generalize the update script (`--host cursor|claude|…` or multi-dest); add `docs/hosts/*.md`. Claude Code likely `.claude/skills/spec`; Antigravity/others once their skill path is known.
4. **Docs / positioning:** README as agent-agnostic workflow + per-host install; CONTRIBUTING not Cursor-only; align with eventual rebrand ([`rebrand-naming.md`](./rebrand-naming.md)) + generic tracker todos. Positioning should say “AI coding agents,” not “for Cursor” alone.

**Defer:** full multi-marketplace publish; perfect AskQuestion/subagent parity (fallbacks enough for v1); generic tracker (orthogonal); splitting `/spec` into sibling skills / new slash prefix (helps UX everywhere, not required for agnosticism; prefix TBD in rebrand note).

### Effort sketch

| Layer | Effort | Notes |
| ----- | ------ | ----- |
| Wording + capability fallbacks in skill | Small–medium | Highest leverage; unblocks Claude Code with a copy/install doc |
| Install script + host docs | Small | Cursor paths become one of N |
| Keep Cursor plugin working | Small | Adapter, not delete |
| Multi-host smoke | Medium | Skill loads + equivalent verbs per host |
| Subagent/cloud parity | Larger | Optional; serial SDD needs a non-subagent mode anyway |

## Create plan for mergin this branch into main

This branch contains a major overhaul of everything - with more to come in near future. We should not only create a change description and good change log, but also inform in the readme about theses changes and that are more to (Rebrand, non-cursor compat (claude code), generic tracker)

## Rebrand / product naming (open)

Name, slash prefix, and positioning are **not decided**. Working exploration (criteria, collision log, shortlist, open questions) lives in [`rebrand-naming.md`](./rebrand-naming.md). Specmill is a provisional working title there only — update that file, not this section, while exploring.

When a name is chosen: promote a real rebrand scope from that note, then remove this pointer (or replace it with the implementation todo).

## converge before archive, plus an "As built" note

**Borrowed from:** Spec Kit `converge`, OpenSpec `sync`/`archive`, GSD `VERIFICATION.md`, and Superpowers' final whole-branch review.

Today, archive moves the folder once every phase is Done or Deferred. Nothing checks that the shipped code still satisfies every `G…` goal and `R…` rule. Nothing checks that the spec still describes what was built, after Close-out deviations have piled up.

- Add a **Converge** step to `stages/implement.md` › Archive, running before the move. It is a read-only pass over the goals, rules, and acceptance scenarios against the code and the Close-out records. The step has two outcomes:
  - **Converged.** No gaps were found, and archive proceeds.
  - **Gaps found.** Each gap is appended as a **Follow-ups** row, or as a new phase that is `Not started`. The step never edits code.
- Add a short **As built** section to `<slug>.spec.md` at archive. It lists binding deviations, things that ended up Deferred, and where the behaviour now lives in the code. This is the cheap, single-folder version of OpenSpec's living specs.
- Borrow GSD's `human_needed` rule. Any acceptance scenario that depends on runtime behaviour with no automated test is listed as unverified, and must have been accepted by a person.

**Fits the bounds:** this is part of an existing action, and the reuse of the analysis checklist keeps it to one skill. It is not a new pipeline. It also gives `analysis-checklist.md` › Spec drift a concrete trigger.

## /spec status across active folders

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

**Superseded** by `spec_docs/cold-reader-ambiguity-gate/`. That folder owns the cold-reader promote gate (optional read-only subagent with same-session fallback) on every tech and phase promote. Depth-gated full-only wording is not an independent open decision.

## Red flags and rationalisation tables

**Borrowed from:** Superpowers and Agent Skills.

Add short "Thought → Reality" tables to `implement.md` and `create-spec.md` for the few rules agents most often bend. Examples:

- "The worker said tests pass" → check the diff and the Close-out output.
- "This tiny edit doesn't need the review" → the review always runs.

Superpowers' own guidance says to use this form only for **discipline** failures, not for omissions. Add a table only where an eval (B1) shows a real violation, so the tables do not add bloat.

## Retrospective at archive

**Borrowed from:** BMAD retrospective and Superpowers finishing-a-branch.

After converge (above), ask one question: "Anything to add to **Project conventions**?" Examples are a missing verify command, a new hotspot, or a principle. If the answer is yes, route to `fill-conventions.md`. This makes each finished spec improve the next one.

