# Flow-redux overhaul (durable summary)

This note is the lasting record of the major skill and docs overhaul landed on the `flow-redux` branch. Squash merge will drop that branch. Readers should not need live commit SHAs to understand what changed.

## What shipped

The `/spec` skill and its docs were reshaped into one clear pipeline: quiet Design, required tech promote, phases on the progressive root, serial implement, then archive. New work no longer uses retired gate/spec/plan basenames, Depth as a create contract, or a separate UI sibling. UI detail lives in optional tech subsections. Epics stay overview-only; children carry Progress. Validate, cold-reader promote checks, and stricter Close-out / Gates rules tighten the loop. Root and `spec_docs` READMEs describe that shape for humans and agents.

## README

The project README positions Spec as a Cursor plugin that ships `/spec`, with GitHub install and Marketplace intent. How to use covers explore, create, epic, tech and phase promote, implement, update, next, audit, and archive. Packet-path prose matches the new emit model: Design plus starter root, always-emitted tech, phases in place. Kind, Epic, validate, Linear, Contribute, and License stay accurate for current behaviour.

## CONTRIBUTING

Contributor guidance still targets this Cursor plugin and the skill under `skills/spec/`. Local-dev layout, the user-skill update script, and PR expectations remain the path for skill changes. Schema-version process is called out for contract-path edits.

## spec_docs/README

The tree README is the project-conventions home. It documents slug-prefixed files, quiet Design, unified tech, progressive root with Phases, epic layout, and that archive is not auto-migrated. Multi-tree `spec_docs` homes are author-chosen. Verify tiers and work-item placeholders stay here for stages that look them up.

## Pull request template

`.github/PULL_REQUEST_TEMPLATE.md` asks for Summary, Type of change, Schema version (equal to main or exactly +1), and Test plan. Contract-path changes need an `UPDATE_CHANGES` hop or an explicit no-bump acknowledgment.

## Workflows

CI includes schema-version checks so branch `SCHEMA_VERSION` stays equal to main or exactly one hop ahead. Maintainer rules remind editors of templates and the D1 role map when those paths move.

## skills/spec entrypoints

`SKILL.md` is the thin dispatcher: read this file, one stage, the named folder, conventions by touch, then writing-style / design-quality as needed. `SCHEMA_VERSION` is `1` with hops recorded in `UPDATE_CHANGES.md`. Stages and templates enforce create → tech → plan → implement → archive. Serial SDD briefs one unit at a time. `/spec update` applies schema hops without inventing behaviour on other actions.

## Active spec_docs (non-archive)

At merge-prep time, active non-archive content under `spec_docs/` is: this merge-prep folder, `todos.md`, `rebrand-naming.md`, and `README.md`. Todos and the rebrand note hold upcoming product direction (rebrand, non-Cursor hosts, generic tracker). They are not shipped behaviour on this overhaul.

## Upcoming (not in this overhaul)

Named roadmap only: product rebrand, non-Cursor hosts (for example Claude Code), and generic tracker support. Those items stay out of the merge story as done work.

## Merge readiness notes

Whole-project review beyond `git diff main...HEAD` (see R4 (whole-project review)):

- **Schema baseline.** Branch ships `skills/spec/SCHEMA_VERSION` as `1` with an empty hop log in `UPDATE_CHANGES.md`. `main` has no `SCHEMA_VERSION` file yet. CI (`schema-version.yml`) will compare this PR against `main`; treat the file as introducing baseline **1**, not a skipped hop.
- **Depth leftover wording.** New work does not persist Depth. `CONTRIBUTING.md` and the PR template Test plan still say “Depth” in a few places. README already warns not to treat lite/standard/full as Depth persistence. Cosmetic follow-up; not a merge blocker for this overhaul.
- **Archive collapse.** About forty finished folders under `spec_docs/archive/` are replaced by this summary plus `.gitkeep`. That is intentional so squash merge does not leave a cluttered archive tree.
- **Active working notes.** `spec_docs/todos.md` and `spec_docs/rebrand-naming.md` stay active. They hold roadmap and naming exploration, not shipped overhaul behaviour.
- **Left out.** `spec_docs/.DS_Store` is local junk only; not part of the merge story.

## Retired archive folder index

Before cleanup, `spec_docs/archive/` held one folder per finished change on this overhaul path. Those directories were removed after this summary was written. Names for search and history:

- agent-visual-checks
- always-emit-tech
- bugfix-kind
- code-close-implementation-plan
- cold-reader-ambiguity-gate
- defer-human-gates
- design-proposal-lead
- deterministic-validator
- diff-only-tech-updates
- drop-v1-wording
- epic-child-state
- epic-folder-suffix
- epic-s-status
- fewer-human-stops
- gate-and-plan-redesign
- gate-control-plane
- generated-tech-creation-flow
- implementation-rigor-epic
- lean-phase-handoff
- lean-template-structure
- merge-ui-into-tech
- mono-repo-spec-docs
- open-questions-split
- per-file-plan-handoff
- phase-execution-blueprint
- reduce-spec-bloat
- scenario-check-off
- semantic-validate-converge
- skill-prose-cleanup
- stakeholder-first-design-gate
- tech-sibling-portfolio
- tech-skim-clarity
- tech-spec-precision
- technical-promotion-contract
- tiered-agent-notes
- update-specs
- verification-review-hardening
- vertical-tech-spec
- workflow-template-redesign
- workflow-template-review
