# Tech emitted ok — technical

Design: [plain-q-numbers-ok.design.md](./plain-q-numbers-ok.design.md).

## Shared

### Rules

#### Shared/R1 (shared helper)

- Shared helper used by more than one slice in real features. Here it exists so validate extracts `Shared/R1 (shared helper)`.

## SL1 (fixture slice)

### Rules

#### SL1/R1 (local rule)

- Slice-local invariant for the fixture. Cite as `SL1/R1 (local rule)` and the slice heading `SL1 (fixture slice)`.

### UI

**Location / opens from:** Fixture validate pass only — see G1 (fixture goal).

**Component:** `tests/fixtures/plain-q-numbers-ok/` — fixture-only because: proves optional UI subsection inside `.tech.md`.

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

Indented fence must not flag bare compounds:

- Example:

  ```text
  SL1/R1
  ```

Shared ordinals across slices stay valid: see SL2 (second slice) and SL2/R1 (another rule).

## SL2 (second slice)

### Rules

#### SL2/R1 (another rule)

- Second-slice rule so Shared ordinals across slices stay valid.
- The setup interview skips Q2 to Q8. Here `Q` numbers name interview questions, not open questions: Q1 asks for the tracker.
