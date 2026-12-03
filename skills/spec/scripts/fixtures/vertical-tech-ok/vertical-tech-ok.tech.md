# Vertical tech ok — technical

Design: [vertical-tech-ok.spec.md](./vertical-tech-ok.spec.md).

## Shared / Generalised

### Rules

#### Shared/R1 (shared helper)

- Shared helper used by more than one slice in real features. Here it exists so validate extracts `Shared/R1 (shared helper)`.

## SL1 (fixture slice)

### Rules

#### SL1/R1 (local rule)

- Slice-local invariant for the fixture. Cite as `SL1/R1 (local rule)` and the slice heading `SL1 (fixture slice)`.

### UI

**Location / opens from:** Fixture validate pass only — see G1 (fixture goal).

**Component:** `skills/spec/scripts/fixtures/vertical-tech-ok/` — fixture-only because: proves optional UI subsection inside `.tech.md`.

#### Interactions

| Action | Control | Result |
| ------ | ------- | ------ |
| Run validate | shell | exit 0 |

#### States

- **Empty:** n/a
- **Loading:** n/a
- **Error:** validate prints findings
- **No permission:** n/a
- **Success:** exit 0

#### Copy

| String | i18n key |
| ------ | -------- |
| Fixture UI subsection | — |
