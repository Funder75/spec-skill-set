# Skill prose cleanup — technical

Technical surface for **skill-prose-cleanup**. [skill-prose-cleanup.design.md](./skill-prose-cleanup.design.md) owns scope, non-goals, and decisions; cite them in full form (`see D1 (detect not emit)`, `see G1 (prose de-bloat)`, `see G2 (stale refs)`, `see G3 (checks green)`). Do not restate those Design-owned facts here.

Edits runtime skill and template prose under keep/cut rules.

### Rules

#### R1 (keep unique cites)

**Lands in:** `skills/spec/SKILL.md` › prose; `skills/spec/stages/*.md` › prose; `skills/spec/design-quality.md` › prose; `skills/spec/writing-style.md` › prose; `skills/spec/analysis-checklist.md` › checklist rows

- When thinning prose for G1 (prose de-bloat), the editor MUST keep every `ID (short name)` cite that is the only pointer to that rule in the touched stretch.
- The editor MUST NOT strip short names from remaining citations for token savings.

> **Agent — Preserve:** Full-form rule citations and detect/resume wording required by D1 (detect not emit).

> **Agent — Local choice:** Treat a stretch as contiguous prose under one heading within one file.

#### R2 (cut repeat noise)

**Lands in:** same surfaces as R1 (keep unique cites)

| Condition | Action |
| --------- | ------ |
| Same rule cited twice in one stretch, and one cite still points at it | MUST remove the duplicate cite |
| Non-rule authoring aside that does not change stage behaviour | MUST remove |
| Unsure whether text is aside vs behaviour/cite | MUST leave it; cut clear duplicate cites first (see Design › Concerns › Over-thinning) |
| Edit would change a stage gate, Progress rule, or emit contract | MUST NOT apply under this rule |

Examples:

- **Input:** One paragraph cites `SL1/R2 (create emit pair)` twice. **Output:** keep one full-form cite; drop the repeat.
- **Input:** A stage file has a parenthetical history note that does not change what the stage writes. **Output:** delete the aside; leave the binding MUST / MUST NOT lines.

> **Agent — Local choice:** When unsure whether prose is a non-rule aside (vs behaviour/cite), leave it; prefer cutting clear duplicate cites first (see Design › Concerns › Over-thinning).

> **Agent — Local choice:** If R2 (cut repeat noise) removal leaves an empty heading or vacant list-only shell with no remaining binding lines, delete the empty shell; do not invent replacement prose.

#### R3 (detect not emit)

**Lands in:** `skills/spec/templates/design.md` › HTML author comment; `skills/spec/templates/tech.md` › seed comments; `skills/spec/design-quality.md` › Author habits and Ready rows; `skills/spec/stages/plan.md` › Preconditions; `skills/spec/stages/implement.md` › write-home and verify prose; `skills/spec/analysis-checklist.md` › Retired filenames / Skipped gate rows; and any other runtime file under `skills/spec/` that still carries contradictory emit wording (see G2 (stale refs))

- Retired basenames for this rule are only `<slug>.gate.md`, `<slug>.spec.md`, and `<slug>.plan.md`.
- The editor MUST search `skills/spec/` for contradictory emit wording of those basenames, a new `## Code scope` table, or `tech: skipped`, then apply the table below to every hit (including files beyond the named Lands in list). See D1 (detect not emit) and G2 (stale refs).
- For every such mention, classify emit vs detect before editing.

| Mention role | Examples | Action |
| ------------ | -------- | ------ |
| Emit / instruct write | "Skip tech via … `tech: skipped`"; "writes the root with … Code scope"; glossary kept in `<slug>.spec.md` / `<slug>.plan.md` as current homes | MUST rewrite to the active emit path: `tech: pending` until promote, then `tech: emitted`; Design without Kind / Epic / Depends / Source / Progress / tech / Doc index headers; root without a new Code scope table; Design + Tech + root as the active homes |
| Detect / resume / flag | Stored `tech: skipped` resume; validator finding for `.gate.md` / `.spec.md` / `.plan.md`; audit Skipped gate row | MUST keep |
| Ban new write | "Do not write `tech: skipped`"; "MUST NOT create `<slug>.plan.md`" | MUST keep |

Examples:

- **Input:** `templates/design.md` says create writes root “with Design and Code scope” and “Skip tech via … `tech: skipped`.” **Output:** rewrite to starter root without Code scope and `tech: pending` until promote emits tech.
- **Input:** `analysis-checklist.md` flags an active folder that still has `tech: skipped` or retired basenames. **Output:** leave the flag row; do not delete it as “stale.”

> **Agent — Local choice:** When R3 (detect not emit) rewrites emit/instruct lines, reuse wording already present in non-stale SKILL, stage, or template stretches for the same obligation; do not invent new emit semantics beyond the Action targets above.

#### R4 (no schema hop for prose)

**Lands in:** `skills/spec/SCHEMA_VERSION`; `skills/spec/UPDATE_CHANGES.md`; `scripts/check-schema-version.sh`

- Guidance-only and HTML-comment prose edits under `skills/spec/templates/` MUST NOT bump `SCHEMA_VERSION` or append an `UPDATE_CHANGES.md` hop.
- When a template seed or the role-map table in `skills/spec/SKILL.md` changes contract meaning (not prose-only), follow this-repo maintainer schema process (`./scripts/check-schema-version.sh` with hop or checked **No schema bump**).
- This change set MUST NOT rewrite `spec_docs/archive/`.

> **Agent — Local choice:** Treat an edit as prose-only unless it changes emit, detect/resume, or stage-gate obligations; only then follow the schema hop / **No schema bump** path.

### Interfaces

### Validate fixtures

Bar for G3 (checks green): existing `*-ok` fixture directories only. Non-ok (expected-fail) fixtures are out of this bar.

- **Kind:** command · **Lands in:** `skills/spec/scripts/validate` › main
- **Command or route:** `/bin/sh skills/spec/scripts/validate`
- **Flags:** optional `--check-paths` (not required for this bar)
- **Environment:** n/a
- **Parameters:** folder path — each existing `*-ok` directory under `skills/spec/scripts/fixtures/`
- **Exit or status:** `0` on clean; non-zero on findings
- **Format markers:** n/a
- **Payload:** n/a
- **Side effects:** stdout findings only; no file writes

### Maintainer schema-version check

- **Kind:** command · **Lands in:** `scripts/check-schema-version.sh` › main
- **Command or route:** `./scripts/check-schema-version.sh`
- **Flags:** n/a (`-h` / `--help` only)
- **Environment:** optional `BASE_REF`; optional `PR_BODY` or `PR_BODY_FILE` when contract paths change
- **Parameters:** n/a
- **Exit or status:** `0` when version and hop-or-ack rules pass
- **Format markers:** checked box form `**No schema bump**` when used
- **Payload:** n/a
- **Side effects:** compares `skills/spec/SCHEMA_VERSION` to `BASE_REF`; may require hop text in `UPDATE_CHANGES.md`

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Unique cite removed while thinning | reject edit; restore cite | editor applying R1 (keep unique cites) |
| Detect/flag row deleted as “stale” | reject edit; restore row | editor applying R3 (detect not emit) |
| `*-ok` fixture validate non-zero after prose edit | fail G3 (checks green); fix prose first | Validate fixtures |
| Schema check fails after prose-only template edit | fail G3 (checks green); revert hop/bump or check **No schema bump** per R4 (no schema hop for prose) | Maintainer schema-version check |

> **Agent — Local choice:** Fix prose first; change a `*-ok` fixture only when it embeds retired emit wording this change set bans under D1 (detect not emit) / G2 (stale refs).
