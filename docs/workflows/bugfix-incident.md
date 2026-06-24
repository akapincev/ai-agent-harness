# Bugfix / Incident Fix Workflow

Use this workflow to fix incorrect behavior or incident-related defects.

## Required Inputs

- Bug report, incident note, failing test, log, or reproduction steps
- Expected behavior
- Actual behavior
- Risk classification

## Agent Roles

1. Intake / Analyst Agent captures reproduction and expected behavior.
2. Planner / Architect Agent identifies likely affected areas and test strategy.
3. Test Designer Agent writes or reviews a regression test from reproduction and expected behavior.
4. Builder Agent implements the minimal fix.
5. Reviewer Agent checks for regression risk and overbroad changes.
6. QA / Verification Agent runs targeted and relevant broader checks.

## Required Gates

- Reproduction or evidence must exist before implementation unless impossible.
- Regression test should be independent from the fix implementation.
- High risk fixes require human approval before implementation and integration.

## Done Criteria

- Bug is reproduced or evidence is documented.
- Fix is minimal and scoped.
- Regression test exists when practical.
- Verification evidence confirms expected behavior.

