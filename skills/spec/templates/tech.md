<!-- Technical spec: how it will be built. Written for a developer who does not know this code.
     Do not repeat the design. Leave out every field and section with nothing to say: never write n/a. Remove every comment.
     A finished example: examples/booking-reminders/booking-reminders.tech.md -->

# {{Title}}: technical spec

What people get is in the [design](./{{slug}}.design.md).

## Approach

{{Three to five sentences: how it works, and which existing code it builds on.}}

<!-- One concern: put Files and the rules directly here, without parts.
     Several: one section per part. Start with "Used by several parts" when something is shared. -->

## Part 1 ({{short name}})

{{What this part does, and where it ends.}}

**Files:**

- `{{path}}` › `{{symbol}}`: {{what changes}}
- `{{path}}` (new, because {{reason}}): {{what it holds}}

**Copy this pattern:** `{{path}}` › `{{symbol}}`. {{What to copy.}}
**Also update these callers:** `{{path}}` › `{{symbol}}`

- {{A rule: what the code must or must not do, with exact values.}}

### {{Data shape, or errors}}
<!-- A table only for real data, such as fields or error cases. -->

| {{Field}} | {{Type}} | {{Rule}} |
| --------- | -------- | -------- |
| {{…}} | {{…}} | {{…}} |

## Risks

- **{{Risk}}.** {{What could go wrong, and what limits it.}}
