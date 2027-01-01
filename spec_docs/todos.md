# Loose ideas before creating actual specs

Ideas for before moving into specs.

Once promoted to a spec - we should remove it entirely from here.

## Small to-do's (or features that needs elaboration)

- Better collaboration tools
- Check if a linear synced plan is updated if the phases are started from cursor ide / cursor cloud agents
- Spec ids from epic should be named Spec* ([name of spec]) instead of just S*

## Host support follow-ups

The core and adapter split has shipped: see `docs/hosts/README.md` and `skills/spec/SKILL.md` › Host capabilities. Still open:

- **Smoke tests.** Run the checklist in `docs/hosts/README.md` on Antigravity and Codex. On Claude Code, the create, validate, and subagent steps are still to run.
- **Marketplaces.** Publish beyond the Cursor GitHub install, for example a Claude Code plugin.
- **Implicit runs.** Agents that ignore `disable-model-invocation` need their own setting. Codex uses `agents/openai.yaml`.
- **Slash prefix.** Follows the rebrand ([`rebrand-naming.md`](./rebrand-naming.md)).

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

After Archive Converge (`spec_docs/semantic-validate-converge/`), ask one question: "Anything to add to **Project conventions**?" Examples are a missing verify command, a new hotspot, or a principle. If the answer is yes, route to `fill-conventions.md`. This makes each finished spec improve the next one.

