# ADR-0001: Use A Repo-Based Agent Harness First

Date: 2026-06-24
Status: Accepted

## Context

The team wants enterprise-grade AI agent support for software development across multiple projects and teams.

A custom platform may eventually be useful, but building a platform before workflows are proven would add overhead and delay learning.

## Decision

Start with a repo-based agent harness.

The first harness version consists of:

- Short `AGENTS.md`
- Durable documentation under `docs/`
- Machine-readable role and risk policies under `.agents/`
- Codex custom agent definitions under `.codex/agents/`
- Local verification script under `scripts/`
- PR template for evidence and approvals

## Consequences

Positive:

- Works immediately in ordinary repositories.
- Keeps durable knowledge versioned.
- Avoids early platform complexity.
- Makes agent work reviewable through Git and PRs.

Negative:

- Some enforcement remains manual until CI integration exists.
- Cross-repository reporting is not centralized yet.
- Tool permissions depend on the agent environment until a stronger runtime exists.

## Follow-Up

After the first pilot, evaluate whether to add:

- CI enforcement for `scripts/verify.ps1`
- Central trace collection
- Automated policy validation
- Project templates
