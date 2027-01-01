<!-- The technical spec: where the change lands in the code, and the rules it follows.
     The reader is a developer who does not know this code. Remove every comment and every section that is not needed.
     Each File line names a path and a symbol. Together they are the only list of files to change.
     Do not repeat the design. Link to it. -->

# {{Title}} — technical spec

What users get is in the [design](./{{slug}}.design.md). This file says how the code does it.

<!-- One concern: leave out "Used by several parts" and the "Part" headings, and put the ### sections directly here.
     Several concerns: one "## Part" each, usually two to six.
     Rules are numbered in one sequence through the whole file. -->

## Used by several parts

<!-- Only what two or more parts need. -->

### Rules

#### R1 ({{short name}})

**File:** `{{path}}` › `{{symbol}}`

- {{What the system must do.}}

## Part 1 ({{short name}})

{{What this part does, and in one sentence where it ends.}}

<!-- Notes for whoever builds it. Leave out a note that has nothing to say, but search before you do. -->

> **Copy this pattern:** `{{path}}` › `{{symbol}}`. {{What to copy.}}

> **Also update these callers:** `{{path}}` › `{{symbol}}`

### Rules

<!-- A rule with several conditions needs a small table, or two examples with input and result. -->

#### R2 ({{short name}})

**File:** `{{path}}` › `{{symbol}}` {{(new, because …)}}

- {{…}}

> **Must keep working:** {{…}}

### Data shapes

#### {{TypeName}}

**File:** `{{path}}` › `{{symbol}}`

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| {{…}} | {{…}} | {{yes / no}} | {{…}} | {{user / API / computed}} |

### Interfaces

<!-- A command, an API or a message that changes. Write exact names and values, or n/a. -->

#### {{Name}}

**File:** `{{path}}` › `{{symbol}}`

- **Call:** {{exact command, or method and route}}
- **Input:** {{flags, parameters, payload, environment variables}}
- **Output:** {{response, exit code or status, exact text markers}}
- **Side effects:** {{…}}

### Stored state

| State | Owner | Loaded | Refreshed | Cleared | Saved? |
| ----- | ----- | ------ | --------- | ------- | ------ |
| {{…}} | `{{path}}` › `{{symbol}}` | {{…}} | {{…}} | {{…}} | {{yes / no}} |

### Steps or states

| From | When | Only if | To | Also |
| ---- | ---- | ------- | -- | ---- |
| {{…}} | {{…}} | {{…}} | {{…}} | {{…}} |

### Errors

| Condition | What happens | Handled in |
| --------- | ------------ | ---------- |
| {{…}} | {{…}} | `{{path}}` › `{{symbol}}` |

### Screen

<!-- Only what the design does not already say: components, routes, exact states, text keys. -->

**File:** `{{path}}` › `{{component}}`

- **Actions:** {{control, and what it does}}
- **Empty, loading, error, no access, success:** {{…}}
- **Texts:** {{exact text and key}}
- **Reuse:** `{{path}}` › `{{component}}`

## Risks across parts

<!-- Sign-in, permissions, secrets (names only), stored data, other systems, accessibility, small screens, rollout. -->

- **{{…}}.** {{what changes}} · **Needs you:** {{no, or what to ask}}

## Open questions

### QT1 ({{short name}}) — {{question}}

- **Stops:** {{phase number, or nothing}} · **Suggested answer:** {{…}}
