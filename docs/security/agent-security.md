# Agent Security Rules

Agents operate under least privilege.

## Human Approval Required

Agents must not perform these actions without explicit human approval:

- Access secrets
- Read or mutate production data
- Deploy or release
- Modify infrastructure
- Run destructive commands outside the approved workspace
- Implement high-risk work without approved plan

## Default Deny

If a tool or action is not clearly needed for the approved task, do not use it.

## Reporting

When an agent encounters security-sensitive material, it should stop and report:

- What was encountered
- Why it appears sensitive
- What action was avoided
- What approval or alternative path is needed

