# Release And Change Management

Agents may prepare release artifacts, but humans own release approval.

## Release Notes

Release notes should include:

- User-visible changes
- Operational changes
- Migration notes
- Known risks
- Rollback notes

## Rollback

For medium and high risk changes, document:

- How to disable or revert the change
- Data migration rollback limits
- Monitoring signals after release

## Human-Owned Actions

The following actions require human approval:

- Merge to protected branches
- Deploy
- Release
- Production data mutation
- Secret access

