# Mechanical Quality Gates

Important rules should be mechanically verified whenever practical.

## Required Gates

- Build gate
- Test gate
- Independent test design gate
- Typecheck and static analysis gate
- Lint and formatting gate
- Architecture gate
- Security gate
- Documentation gate
- Evidence gate

## Independent Test Design Gate

The agent that writes production code must not be the sole author of the primary tests that validate the change.

For feature, bugfix, and high-risk workflows:

- Primary acceptance tests should be authored or reviewed by a Test Designer Agent with fresh context.
- The Test Designer Agent should work from requirements, acceptance criteria, specifications, ADRs, reproduction steps, and domain rules.
- Tests should validate behavior and business intent, not implementation details.
- If the specification is ambiguous, the Test Designer Agent must raise the ambiguity instead of guessing silently.
- Builder-authored implementation-adjacent tests do not replace independent specification-based tests.

## Evidence Gate

Completion evidence must include:

- What changed
- What was verified
- Exact commands run
- Test results
- Checks not run and why
- Remaining risks or follow-ups

