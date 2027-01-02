# Backlog

Work that has no spec yet. Write anything here, in any form.
Delete an item when you create its spec, or when it is done or dropped.

## Small tasks and loose ideas

- Better collaboration tools
- Check if a linear synced plan is updated if the phases are started from cursor ide / cursor cloud agents
- Spec ids from epic should be named Spec* ([name of spec]) instead of just S*
- follow-ups from specs should be in a seperate sub section instead of just mixed in the same list as the rest. Then we can also have the "from spec_docs/ddd.md" only at the top of the foloow-up section

## Bigger work

### Host support follow-ups

The core and adapter split has shipped: see `docs/hosts/README.md` and `skills/spec/SKILL.md` › Host capabilities. Still open:

- **Smoke tests.** Run the checklist in `docs/hosts/README.md` on Antigravity and Codex. On Claude Code, steps 3 to 6 are still to run.
- **Marketplaces.** Publish beyond the Cursor GitHub install, for example a Claude Code plugin.
- **Implicit runs.** Agents that ignore `disable-model-invocation` need their own setting. Codex uses `agents/openai.yaml`.
- **Slash prefix.** Follows the rebrand ([`rebrand-naming.md`](./rebrand-naming.md)).

### Red flags and rationalisation tables

**Borrowed from:** Superpowers and Agent Skills.

Add short "Thought → Reality" tables to `implement.md` and `create-spec.md` for the few rules agents most often bend. Examples:

- "The worker said tests pass" → check the diff and the recorded checks.
- "This tiny edit doesn't need the review" → the review always runs.

Superpowers' own guidance says to use this form only for **discipline** failures, not for omissions. Add a table only where an eval (B1) shows a real violation, so the tables do not add bloat.

## Follow-ups

- Try the new workflow for real: build one small and one large feature, and count the questions that came after the design was approved (from [the workflow review](./workflow-review.md))
- Give the old and the new version of one design to someone outside the project, and ask which is easier to follow (from [the workflow review](./workflow-review.md))
