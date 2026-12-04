# Tech spec precision

## Proposal

- **What:** Make technical specs pin exact contracts, branching, and codebase anchors before planning.
- **Why:** Loose interface prose and late caller discovery force implementers to invent details during coding.

The technical template and promote stage require exact names, parameters, exit or status codes, and format markers. Multi-condition rules get decision tables or concrete examples. Slices name patterns to mirror and callers to update before phases start.

- **Who and when:** Spec authors and coding agents promoting to technical specs, then implementing from those docs.

## Out of scope

- Phase Approach and test-plan changes. Those belong to S2 (execution blueprint).
- The cold-reader ambiguity pass. That belongs to S3 (ambiguity gate).
- Review rubric and check-owner hardening. Those belong to S4 (verification hardening).
- New top-level External contracts or Branching examples sections. This work extends Interfaces and Rules instead (see D1 (extend surfaces)).

## Goals and acceptance criteria

**In short:** Wire contracts are exact. Branching is exemplified. Patterns and callers are named before coding.

### G1 (exact wire contracts) — External interfaces name exact wire details

Source: implementation-rigor-epic › S1 (tech precision)

- Commands, flags, environment variables, HTTP endpoints, exit or status codes, and format strings use exact names and parameters.
- Literal format markers appear as literals, not paraphrases.
- Interface guidance in the technical template and promote stage requires those fields when an external surface exists.
- design-quality and analysis-checklist flag loose prose where an exact wire contract is needed.

### G2 (branching examples) — Multi-condition rules show how inputs resolve

Source: implementation-rigor-epic › S1 (tech precision)

- Rules with precedence, bootstrap, or other multi-condition logic carry a compact decision table or concrete input-to-output examples.
- Promote guidance and quality checks require that evidence before the technical spec is accepted.
- Simple single-condition rules stay as ordinary rule bullets. They do not need a table.

### G3 (pattern and callers) — Slices name what to mirror and who must change

Source: implementation-rigor-epic › S1 (tech precision)

- Technical slices record reference patterns to mirror when implementing a contract change.
- They record existing callers that must be updated before coding starts.
- Agent callouts carry those notes. Human-primary Rules, Data shapes, and Interfaces keep their current names.
- Schema catalog hops run only when the new template shape would break active specs (see D2 (conditional schema hop)).

## User journeys

**In short:** Promote pins contracts. Implementers follow those pins without inventing wire details.

### Promote a technical spec with contracts

Starting point: An author has an accepted design that needs commands, APIs, or branching rules.

1. The author promotes to technical specs.
2. The agent fills Interfaces with exact names, parameters, codes, and format markers.
3. For multi-condition rules, the agent adds a decision table or input-to-output examples.
4. The agent records mirror patterns and affected callers in Agent callouts on the owning slice.
5. The author reviews the technical spec before phases.

End state: The technical sibling is specific enough that a later implementer does not invent wire contracts.

Goes wrong when:

- Interfaces stay as loose summaries. G1 (exact wire contracts) prevents that.
- Precedence stays implied in prose. G2 (branching examples) prevents that.
- Callers surface only mid-coding. G3 (pattern and callers) prevents that.
- Empty Interfaces or decision tables appear when nothing needs them. Constraints › Omit empty pins prevent that.

Covers: G1 (exact wire contracts), G2 (branching examples), G3 (pattern and callers)

### Implement from a pinned technical spec

Starting point: A phase is ready and the technical spec already pins contracts.

1. The agent reads the named slices and their Interfaces and Rules.
2. It mirrors the recorded reference pattern and updates listed callers.
3. It implements without inventing environment variable names, format strings, or precedence.

End state: Code matches the pinned contracts, or Close-out records a deliberate departure.

Goes wrong when:

- The technical spec omitted callers or patterns. G3 (pattern and callers) prevents that.

Covers: G1 (exact wire contracts), G3 (pattern and callers)

## Constraints

- **Preserve.** Lands in lines stay the single binding file contract. Do not restore Code scope or Deliverables.
- **Preserve.** Existing Agent Preserve callouts and human-primary section names stay.
- **Scope.** Touch the technical template, tech-specs stage, design-quality, analysis-checklist, and schema hops only when the shape breaks active specs.
- **Omit empty pins.** No external surface → omit Interfaces. Single-condition rules stay bullets. No callers → omit Update-callers. No breaking shape → no schema hop (D2 (conditional schema hop)).

## Decisions

### D1 (extend surfaces) — Strengthen Interfaces and Rules, do not add peer sections

- **Date:** 2026-12-04 · **Area:** technical template shape
- **Why:** Authors already look under Interfaces and Rules. New peer sections would split the same facts.
- **Rejected:** Dedicated External contracts and Branching examples sections

### D2 (conditional schema hop) — Hop only when active specs would break

- **Date:** 2026-12-04 · **Area:** schema catalog
- **Why:** Guidance-only template comments need no hop. A shape that invalidates active folders does.
- **Rejected:** Always bumping SCHEMA_VERSION for every author-guidance tweak

## Notes

- **Epic trace.** Outcomes and includes come from implementation-rigor-epic › S1 (tech precision). Later siblings own phase packets, ambiguity gates, and review rubrics.
