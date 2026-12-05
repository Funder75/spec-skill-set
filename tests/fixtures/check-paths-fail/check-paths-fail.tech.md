# Check paths fail — technical

Design: [check-paths-fail.design.md](./check-paths-fail.design.md).

Flat-body tech (no SL wrappers) so slice coverage stays quiet when Phases appear elsewhere.

### Rules

**Lands in:** `missing-extend-target/does-not-exist` › path probe target

- Extend landing line whose path token is absent on disk. Default validate stays clean; `--check-paths` must fail.
