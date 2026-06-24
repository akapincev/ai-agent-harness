# Architecture Overview

This repository starts with a repo-based agent harness.

The harness is not a custom runtime. It is a set of durable repository conventions that guide agent work:

- `AGENTS.md` provides the short entry point.
- `docs/workflows/` defines repeatable workflows.
- `docs/quality/` defines mechanical gates.
- `docs/security/` defines security and approval constraints.
- `docs/operations/agent-invocation-rules.md` defines how custom agents are selected and invoked.
- `.agents/` contains neutral machine-readable role and risk policies.
- `.codex/agents/` contains project-scoped Codex custom agent definitions.
- `scripts/verify.ps1` provides the local verification entry point.

## Operating Layers

1. Governance: risk classification, approval rules, security, auditability.
2. Workflow: feature, bugfix, refactor, review, release, ADR.
3. Agent roles: analyst, planner, builder, test designer, reviewer, QA, release.
4. Execution: repository, isolated workspace, verification scripts, CI, logs.

## Architecture Decisions

Architecture decisions are stored in `docs/architecture/decisions/`.

Create an ADR when a change introduces or modifies:

- Module or service boundaries
- Data model or persistence patterns
- Framework, library, or platform choices
- Security, authentication, deployment, or observability strategy
- Cross-team or multi-project behavior
- Exceptions to existing architecture rules
