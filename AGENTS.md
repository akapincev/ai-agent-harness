# Agent Guide

This repository uses a repo-based enterprise AI agent harness.

Core rule:

> Agents execute. Humans approve. CI verifies. The repository remembers.

## Start Here

Before changing code or documentation, read:

1. `docs/README.md`
2. `docs/operations/agent-invocation-rules.md`
3. The relevant workflow in `docs/workflows/`
4. `docs/quality/mechanical-gates.md`
5. `docs/security/agent-security.md`
6. Any relevant ADR in `docs/architecture/decisions/`

## Planning Rule

Every agent task requires a plan.

- Low risk: short plan in the thread or PR comment.
- Medium risk: visible plan with scope, affected modules, tests, and risks; human approval before implementation.
- High risk: formal plan plus ADR, security review, migration plan, or release plan where relevant; human approval before implementation and integration.

## Role Separation

The agent that writes production code must not be the sole author of the primary tests that validate the change.

- Builder Agent implements approved production changes.
- Test Designer Agent writes or reviews primary acceptance tests from requirements, acceptance criteria, specs, ADRs, reproduction steps, and domain rules.
- QA / Verification Agent runs checks and reports evidence.

## Codex Custom Agents

Project-scoped Codex custom agents live in `.codex/agents/`.

The `.agents/` directory contains neutral policy metadata for this harness. The `.codex/agents/` directory contains the actual Codex custom agent definitions used for spawned subagent sessions.

When spawning subagents, use the custom agent profile as the role definition and pass only task-specific context in the invocation prompt. See `docs/operations/agent-invocation-rules.md`.

## Verification

Run the local verification harness before claiming completion:

```powershell
./scripts/verify.ps1
```

If a check cannot run, report the exact command, reason, and risk.

## Human-Owned Actions

Agents must not perform these actions without explicit human approval:

- Merge to protected branches
- Release or deploy
- Access or mutate production data
- Access secrets
- Execute destructive commands outside the approved workspace
- Implement high-risk changes without approved plan
