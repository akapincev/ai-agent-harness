# Feature Delivery Workflow

Use this workflow for new product or engineering capabilities.

## Required Inputs

- Requirement or user story
- Acceptance criteria
- Risk classification
- Relevant docs, ADRs, and constraints

## Agent Roles

1. Intake / Analyst Agent clarifies requirements and acceptance criteria.
2. Planner / Architect Agent creates the implementation plan.
3. Test Designer Agent drafts or reviews primary acceptance tests from the specification.
4. Builder Agent implements the approved change.
5. Reviewer Agent reviews implementation, risks, and test adequacy.
6. QA / Verification Agent runs checks and reports evidence.
7. Release / Change Agent prepares PR and release notes when needed.

## Required Gates

- Plan exists for every change.
- Medium and high risk changes require human approval before implementation.
- Primary acceptance tests are authored or reviewed independently from the Builder Agent.
- Verification evidence is attached before completion is claimed.

## Done Criteria

- Acceptance criteria are satisfied.
- Required tests pass or skipped checks are explained.
- Documentation is updated when behavior, architecture, operation, or security changes.
- PR summary includes changed files, verification evidence, and remaining risks.

