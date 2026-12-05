## Summary

<!-- What does this change, and why? -->

## Type of change

- [ ] Bug fix
- [ ] Skill / stage / template behaviour
- [ ] Docs
- [ ] Scripts or plugin metadata
- [ ] Other

## Schema version

Branch `skills/spec/SCHEMA_VERSION` may equal `main`. If it differs, it MUST be exactly `main + 1` (no jumps or downgrades).

When this PR changes contract paths (`skills/spec/templates/` seeds or the D1 role map in `skills/spec/SKILL.md`), either add a new hop in `skills/spec/UPDATE_CHANGES.md` (with a matching bump when the hop advances the integer) **or** check the box below.

- [ ] **No schema bump** — contract paths changed without a new `UPDATE_CHANGES` hop (acknowledge non-breaking)

## Test plan

- [ ] Exercised the affected `/spec` stage or path (or `/spec-local` if using the local-dev layout)
- [ ] Confirmed Kind / progress behaviour still matches `skills/spec` docs if those were touched
- [ ] README / CONTRIBUTING updated if the change affects install or contrib flow
- [ ] Ran `./scripts/check-schema-version.sh` when contract paths, `SCHEMA_VERSION`, or `UPDATE_CHANGES.md` changed

## Related

<!-- Issue number or “n/a” -->
