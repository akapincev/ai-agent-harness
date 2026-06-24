# Agent Invocation Rules

These rules define how Codex subagents must be invoked in this repository.

## Source Of Truth

Project-scoped custom agents live in `.codex/agents/`.

Those TOML files are the source of truth for agent roles, behavior, model choices, sandbox defaults, and durable role instructions.

The orchestrator must not redefine an agent role from scratch in a task prompt.

## Invocation Contract

Every subagent invocation must include only task-specific context:

- Agent name to use, matching the `name` field in `.codex/agents/*.toml`.
- Concrete task objective.
- Scope and allowed write area.
- Whether the agent may edit files.
- Required output format.
- Evidence expected before completion.
- Follow-up gate, such as spec review, code review, or QA verification.

## Correct Pattern

Use the custom agent profile as the role definition, then provide the concrete task.

```text
Use the project custom agent `test-designer`.

Task:
Write acceptance and contract test cases for the approved Feature Intake capability.

Inputs:
- Approved spec path
- Relevant ADR paths

Constraints:
- Do not inspect the Builder implementation before drafting primary tests.
- Do not edit production code.

Output:
- Test scenarios
- Acceptance criteria coverage matrix
- Open questions
```

## Incorrect Pattern

Do not spawn a generic agent and recreate the role in the task prompt.

```text
Spawn explorer.
You are the Test Designer Agent...
```

This bypasses the durable custom agent profile and makes the role definition depend on chat history.

## Tooling Limitation

If the current Codex surface does not expose a project custom agent as a selectable `agent_type`, the orchestrator must state that limitation explicitly.

In that case, the fallback is:

1. Read the relevant `.codex/agents/<agent>.toml`.
2. Treat its `developer_instructions` as authoritative.
3. Pass only the missing task-specific context to the spawned session.
4. Mark the run as a fallback invocation in the summary.

The fallback is acceptable for exploration, but it is not the preferred operating mode for implementation or review work.

## Role Separation

The Builder Agent must not be the sole author of the primary tests that validate its own implementation.

The Test Designer Agent works from specs, ADRs, acceptance criteria, reproduction steps, and domain rules. It should not derive primary tests from the Builder's implementation.

## Recommended Sequence

For medium-risk or higher backend work:

1. `analyst`: clarify business capability and acceptance criteria.
2. `planner-architect`: define architecture, boundaries, and ADR needs.
3. `test-designer`: define primary acceptance, contract, and risk-based tests.
4. `builder`: implement against approved spec and test intent.
5. `reviewer`: review correctness, maintainability, security, and missing tests.
6. `qa-verification`: run verification and report evidence.
7. `release-change`: prepare release, rollback, and change notes when relevant.

## Human Gate

The orchestrator must keep humans in control of:

- Scope approval.
- Architecture decisions.
- High-risk implementation approval.
- Merge, release, and deployment decisions.
