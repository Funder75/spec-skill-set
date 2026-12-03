# Drop v1 wording

## Proposal

- **What:** Stop using “v1” as if a folder or the skill were product-versioned.
- **Why:** A spec already defines one shippable slice. “v1” reads like a product version and confuses authors.

Replace author-facing epic labels (`v1 includes` / `v1 excludes`) with plain `Includes` / `Excludes`. Rephrase the same shorthand in live skill stages, helpers, README, and matching fixtures so bounds stay clear without a version word.

- **Who and when:** Spec authors seeding epics or reading skill guidance, and agents following create / promote / plan stages.

## Out of scope

- Rewriting archived folders under `spec_docs/archive/`.
- Rewriting active folders’ historical prose unless a fixture or validate path requires it.
- Adding a product-version field on Design or the gate.
- The Gated product rename or multi-command skill split.

## Goals and acceptance criteria

### G1 (author labels) — Epic seeds and create mapping use Includes / Excludes

- Epic TL;DR and suggested-spec bullets use `Includes` and `Excludes` instead of `v1 includes` and `v1 excludes`.
- Create-spec-for maps `Excludes` into child Out of scope and `Includes` plus Outcomes into child goals.
- Root README epic-seed copy matches those labels.

### G2 (skill hedges) — Live skill copy drops “v1” as a version or scope shorthand

- Stages, `SKILL.md`, design-quality, analysis checklist, Linear link-document notes, and project README no longer use “v1” for shipping bounds or scope.
- Matching fixtures under `skills/spec/scripts/fixtures/` stay consistent with the live templates and stages.
- Bounds that used to say “in v1” keep the same meaning in plain words (“for now”, “out of scope”, or the rule stated with no version word).

## User journeys

n/a — authors and agents edit skill and README copy; there is no end-user product UI.

## Edge cases

- **Fixture vs archive.** Change fixtures the validate script reads. Leave archived design prose that still says “v1” alone.
- **Banned heading.** Create still must not emit a `Capabilities (v1)` section; drop the “(v1)” from that ban text when updating create-spec.
- **Example tables.** design-quality “Bad vs good” rows that demonstrate “Not in v1” must show the new Out of scope wording instead.

## Decisions

### D1 (includes excludes) — Author labels are Includes / Excludes

- Chosen over “In scope” / “Out of scope” on the epic seed so Out of scope stays the Design section name and the seed bullets stay short.

### D2 (plain bounds) — Skill hedges drop the version word and keep the bound

- “Share one home tree in v1” becomes a plain same-tree rule (or “for now” only when a later change is explicitly deferred).
- No product-version field is added to Design or the gate.

### D3 (no archive rewrite) — Archived corpus stays as historical prose

- Active work and fixtures update; `spec_docs/archive/` does not.
