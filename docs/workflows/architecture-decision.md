# Architecture Decision Workflow

Use this workflow when a change affects architecture, boundaries, platform choices, security posture, deployment model, or cross-project behavior.

## Triggers

- New module or service boundary
- New data model or persistence pattern
- Framework, library, or platform choice
- Security, authentication, deployment, or observability change
- Cross-team or multi-project impact
- Exception to existing architecture rules

## Required Inputs

- Problem statement
- Constraints
- Options considered
- Recommended decision
- Consequences

## Agent Roles

1. Planner / Architect Agent drafts the ADR.
2. Reviewer Agent challenges options, risks, and consequences.
3. Human architecture owner approves or rejects the decision.
4. Builder Agent implements only after required approval.

## ADR Location

Store ADRs in:

```text
docs/architecture/decisions/
```

## Done Criteria

- ADR records context, decision, alternatives, and consequences.
- Approval is recorded before implementation for high-risk decisions.
- Mechanical rules are added when the decision should be enforced permanently.

