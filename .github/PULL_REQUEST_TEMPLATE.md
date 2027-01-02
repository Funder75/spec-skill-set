## Summary

<!-- What does this change, and why? -->

## Type of change

- [ ] Bug fix
- [ ] Skill / stage / template behaviour
- [ ] Docs
- [ ] Scripts, agent adapter, or plugin metadata
- [ ] Other

## Schema version

Branch `skills/spec/SCHEMA_VERSION` may equal `main`. If it differs, it MUST be exactly `main + 1` (no jumps or downgrades).

When this PR changes `skills/spec/templates/` or the table of file names in `skills/spec/spec-docs.md`, either add a step to `skills/spec/UPDATE_CHANGES.md` and raise the version by one, **or** tick the box below.

- [ ] **No schema bump** — templates or file names changed, and existing folders do not have to

## Test plan

- [ ] Exercised the affected `/spec` stage or path (name the agent you used)
- [ ] Ran `sh tests/run-fixtures.sh` when the checker or a template changed
- [ ] Ran `bash tests/package-claude-account-skill/run.sh` when the packager changed
- [ ] README / CONTRIBUTING updated if the change affects install or contrib flow
- [ ] Ran `./scripts/check-schema-version.sh` when templates, file names, `SCHEMA_VERSION`, or `UPDATE_CHANGES.md` changed

## Related

<!-- Issue number or “n/a” -->
