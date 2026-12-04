# Tech spec precision — technical

Technical surface for **tech-spec-precision**. [tech-spec-precision.design.md](./tech-spec-precision.design.md) owns scope, non-goals, journeys, and decisions. Cite them in full form (`see D1 (extend surfaces)`).

This file owns the pins inside Interfaces, Rules, and the quality checks. Phase packets, the ambiguity pass, and the review rubric stay with their own specs.

Requirements stay in HTML comments and promote-stage prose. Active specs keep their current headings.

> **Agent — Mirror:** Extend every Shared and slice Interfaces comment and Rules comment in `skills/spec/templates/tech.md`. Copy the existing `> **Agent — Preserve:**` callout shape for the two new callouts. Add rows to `Ready to implement` and `Missing — docs` the same way those tables already grow.

> **Agent — Update callers:**
>
> - `skills/spec/templates/tech.md` › every Shared and slice `### Interfaces` and `### Rules`
> - `skills/spec/stages/tech-specs.md` › `## Writing`
> - `skills/spec/design-quality.md` › `Ready to implement`
> - `skills/spec/analysis-checklist.md` › `Missing — docs`

### Rules

**In short:** Wire lines use exact tokens. Empty pins are omitted. Branching evidence sits under its rule. Callouts name patterns and callers. Checks flag misses. The schema integer stays 1.

#### R1 (wire lines) — Interface lines use exact tokens

**Lands in:** `skills/spec/templates/tech.md` › every Shared and slice `### Interfaces`

See G1 (exact wire contracts). Each Interfaces comment lists every field in Interface entry below. Kind stays `command`, `API`, or `message`.

A filled line MUST be an exact token or `n/a`. A paraphrase MUST NOT replace that token. Literal format markers appear as literals.

> **Agent — Preserve:** Payload stays. Side effects stay. The three Kind values stay.

#### R2 (omit or pin) — Each pin is present or omitted

**Lands in:** `skills/spec/templates/tech.md` › every Shared and slice `### Interfaces`

**Lands in:** `skills/spec/templates/tech.md` › every Shared and slice `### Rules`

**Lands in:** `skills/spec/stages/tech-specs.md` › `## Writing`

See the omit-empty constraint in [tech-spec-precision.design.md](./tech-spec-precision.design.md) › Constraints. `## Writing` refuses a technical spec that breaks this table. The stage cites the template fields. The field list has one home, Interface entry below.

| Pin | When | Emit |
| --- | ---- | ---- |
| Interface lines | No command, API, or message | Omit `### Interfaces` |
| Interface lines | A surface exists | Each wire line is exact or `n/a` |
| Rule body | One condition | A bullet only |
| Rule body | Precedence, bootstrap, or two inputs | Table or two examples under the rule |
| Mirror callout | No nearby pattern | Omit `Agent — Mirror` |
| Mirror callout | A nearby pattern exists | `Agent — Mirror` with path and symbol |
| Caller callout | No caller must change | Omit `Agent — Update callers` |
| Caller callout | A caller must change | `Agent — Update callers` with each caller |
| Schema catalog | Comments and stage prose only | No version bump and no hop |
| Schema catalog | New required heading or rejecting validate check | Hop block and integer bump |

> **Agent — Writing refuse samples:** Paste short refuse lines into `## Writing`. Adapt wording; keep the pin names.
>
> - Refuse when a surface exists and any wire line is a paraphrase: "Refuse emit: wire lines must be exact tokens or `n/a` (see Interface entry)."
> - Refuse when a multi-condition rule has neither a decision table nor two examples: "Refuse emit: multi-condition rules need a table or two input-to-output examples under the rule."
> - Refuse when Interfaces, a branch table, or a caller callout is present but empty: "Refuse emit: omit empty Interfaces, branch tables, and caller callouts."
> - Refuse when Mirror or Update callers is omitted before search finishes: "Refuse omit of Mirror or Update callers until Lands in symbols and nearby tests are searched."

#### R3 (branch evidence) — Branching stays under the rule

**Lands in:** `skills/spec/templates/tech.md` › every Shared and slice `### Rules`

**Lands in:** `skills/spec/stages/tech-specs.md` › `## Writing`

See G2 (branching examples) and D1 (extend surfaces). A multi-condition rule is one that R2 (omit or pin) marks for a table or examples. The evidence sits under that rule.

Either row below is enough. Both at once are allowed. A single-condition rule stays a bullet.

| Evidence | Minimum |
| -------- | ------- |
| Decision table | Conditions and the result |
| Examples | Two input-to-output pairs |

> **Agent — Preserve:** Existing rule bullets stay. Existing `Agent — Preserve` callouts stay.

#### R4 (mirror callers) — Callouts name the pattern and the callers

**Lands in:** `skills/spec/templates/tech.md` › every Shared and slice `### Rules`

**Lands in:** `skills/spec/stages/tech-specs.md` › `## Writing`

See G3 (pattern and callers). A slice carries at most one Mirror callout and one Update callers callout. A flat body counts as one slice. Place them after the slice lead and before Rules.

Headings stay `Rules`, `Data shapes`, and `Interfaces`. Omit a callout when R2 (omit or pin) says omit.

Before omitting Mirror or Update callers, `## Writing` MUST require a search of Lands in symbols and nearby tests. Omit only when that search finds no pattern and no caller that must change.

Use these shapes:

> **Agent — Mirror:** `path` › `symbol`. One sentence on what to copy.

> **Agent — Update callers:** one `path` › `symbol` per caller that must change.

When the caller note is a table, put it under `### Agent — Update callers`. See [writing-style.md](../../skills/spec/writing-style.md) › Agent notes › Heavy out. The table stays outside the callout.

#### R5 (quality flags) — Checks flag a missed pin

**Lands in:** `skills/spec/design-quality.md` › `Ready to implement`

**Lands in:** `skills/spec/analysis-checklist.md` › `Missing — docs`

Add these four rows to both tables. Use the same check name in each file. Keep the rows in the existing tables.

In design-quality, copy **Pass when**. In the analysis checklist, copy **Flag when**. Do not paste Pass when into Flag when.

| Check | Pass when | Flag when |
| ----- | --------- | --------- |
| Loose wire contract | Each wire line is an exact token or `n/a` | A wire line is a paraphrase instead of an exact token or `n/a` |
| Missing branch evidence | Each multi-condition rule has a table or two examples | A multi-condition rule has neither a table nor two examples |
| Empty pin | No empty Interfaces block, branch table, or caller callout | An empty Interfaces block, branch table, or caller callout is present |
| Missing mirror or callers | Each pattern and caller found by the Lands in / nearby-tests search has its callout | A found pattern or caller has no Mirror or Update callers callout |

#### R6 (no schema hop) — Guidance leaves the schema integer

**Lands in:** `skills/spec/templates/tech.md` › every Shared and slice `### Interfaces`

See D2 (conditional schema hop). This change stays in HTML comments and in `## Writing`. `skills/spec/SCHEMA_VERSION` stays `1`. `skills/spec/UPDATE_CHANGES.md` gains no hop block.

`skills/spec/scripts/validate` stays unchanged. A later required heading, or a validate check that rejects active specs, is the hop row in R2 (omit or pin).

> **Agent — Preserve:** A non-breaking template edit still uses the **No schema bump** box in `.github/PULL_REQUEST_TEMPLATE.md`.

### Data shapes

#### Interface entry

**Lands in:** `skills/spec/templates/tech.md` — extend every Shared and slice `### Interfaces` comment

Lines a technical spec writes for one external surface. Every field is present. `n/a` means that surface has no such token. Format markers are the literal characters, written in backticks.

| Field | Required | Fill |
| ----- | -------- | ---- |
| Kind | yes | `command`, `API`, or `message` |
| Lands in | yes | `path` › `symbol` |
| Command or route | yes | Exact command or route, or `n/a` |
| Flags | yes | Exact flag tokens, or `n/a` |
| Environment | yes | Exact variable names, or `n/a` |
| Parameters | yes | Name plus position or type, or `n/a` |
| Exit or status | yes | Exact codes, or `n/a` |
| Format markers | yes | Literal markers, or `n/a` |
| Payload | yes | Binding fields |
| Side effects | yes | Effect, or `n/a` |

Copy this line order into each Interfaces comment. The tokens show the exact form. `refreshSession` is a sample symbol only.

```markdown
### Refresh session

- **Kind:** API · **Lands in:** `src/session.ts` › `refreshSession`
- **Command or route:** `POST /session/refresh`
- **Flags:** n/a
- **Environment:** `SESSION_SECRET`
- **Parameters:** `token` header, string
- **Exit or status:** `204` success, `401` expired
- **Format markers:** n/a
- **Payload:** opaque session token
- **Side effects:** rotates the session cookie
```
