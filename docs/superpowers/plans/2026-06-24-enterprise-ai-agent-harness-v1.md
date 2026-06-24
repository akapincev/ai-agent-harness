# Enterprise AI Agent Harness v1 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build the first repo-based enterprise AI agent harness from the operating model spec.

**Architecture:** This implementation creates durable repository knowledge first: `AGENTS.md`, workflow playbooks, role policies, quality gates, and verification scripts. It does not build a custom runtime; it establishes a practical harness surface that Codex or other agents can follow across projects.

**Tech Stack:** Markdown documentation, PowerShell verification script, JSON policy files, Git repository hygiene.

---

## Scope Check

The source spec covers an operating model and a repo-based first implementation. This plan implements the first repo-based version only. It does not implement a custom agent platform, cloud execution environment, CI provider integration, or vendor-specific runtime.

Source spec:

- `D:/projects-ai/docs/superpowers/specs/2026-06-23-enterprise-ai-agent-operating-model-design.md`

## File Structure

Create and maintain these files:

- `D:/projects-ai/.gitignore`: local tool/cache exclusions.
- `D:/projects-ai/AGENTS.md`: short navigational entry point for agents.
- `D:/projects-ai/docs/README.md`: documentation map.
- `D:/projects-ai/docs/architecture/overview.md`: architecture and decision entry point.
- `D:/projects-ai/docs/architecture/decisions/ADR-0001-repo-based-agent-harness.md`: first architecture decision record.
- `D:/projects-ai/docs/workflows/feature-delivery.md`: feature workflow playbook.
- `D:/projects-ai/docs/workflows/bugfix-incident.md`: bugfix workflow playbook.
- `D:/projects-ai/docs/workflows/architecture-decision.md`: ADR workflow playbook.
- `D:/projects-ai/docs/quality/mechanical-gates.md`: quality gate definitions.
- `D:/projects-ai/docs/security/agent-security.md`: security rules for agent work.
- `D:/projects-ai/docs/operations/release-change-management.md`: release and rollback expectations.
- `D:/projects-ai/docs/plans/README.md`: durable vs temporary plan rules.
- `D:/projects-ai/.agents/roles.json`: machine-readable agent role policy.
- `D:/projects-ai/.agents/risk-policy.json`: machine-readable risk policy.
- `D:/projects-ai/.github/pull_request_template.md`: PR evidence template.
- `D:/projects-ai/scripts/verify.ps1`: local verification harness.

## Task 1: Repository Hygiene

**Files:**

- Create: `D:/projects-ai/.gitignore`
- Inspect/repair: `D:/projects-ai/.git`

- [ ] **Step 1: Inspect Git state**

Run:

```powershell
git -C D:/projects-ai status --short
```

Expected now: command fails because `D:/projects-ai/.git` is an empty directory, not a valid Git metadata directory.

- [ ] **Step 2: Remove empty invalid `.git` directory only if it is empty**

Run:

```powershell
$gitPath = 'D:/projects-ai/.git'
$items = Get-ChildItem -Force $gitPath -ErrorAction Stop
if ($items.Count -ne 0) {
  throw ".git is not empty; stop and inspect manually."
}
Remove-Item -LiteralPath $gitPath -Force
```

Expected: no output and `D:/projects-ai/.git` no longer exists.

- [ ] **Step 3: Initialize Git repository**

Run:

```powershell
git -C D:/projects-ai init
```

Expected: Git reports that it initialized an empty repository in `D:/projects-ai/.git/`.

- [ ] **Step 4: Create `.gitignore`**

Create `D:/projects-ai/.gitignore` with this exact content:

```gitignore
# Local IDE state
.idea/
.vscode/

# Codex and local agent runtime state
.superpowers/

# OS noise
Thumbs.db
Desktop.ini

# Logs and temporary output
*.log
tmp/
temp/
```

- [ ] **Step 5: Verify Git status**

Run:

```powershell
git -C D:/projects-ai status --short
```

Expected: output includes `.gitignore`, `docs/`, and later harness files as untracked or modified files.

- [ ] **Step 6: Commit repository hygiene**

Run:

```powershell
git -C D:/projects-ai add .gitignore docs/superpowers/specs/2026-06-23-enterprise-ai-agent-operating-model-design.md docs/superpowers/plans/2026-06-24-enterprise-ai-agent-harness-v1.md
git -C D:/projects-ai commit -m "docs: add enterprise agent operating model"
```

Expected: commit succeeds.

## Task 2: Agent Entry Point And Documentation Map

**Files:**

- Create: `D:/projects-ai/AGENTS.md`
- Create: `D:/projects-ai/docs/README.md`

- [ ] **Step 1: Create `AGENTS.md`**

Create `D:/projects-ai/AGENTS.md` with this exact content:

```markdown
# Agent Guide

This repository uses a repo-based enterprise AI agent harness.

Core rule:

> Agents execute. Humans approve. CI verifies. The repository remembers.

## Start Here

Before changing code or documentation, read:

1. `docs/README.md`
2. The relevant workflow in `docs/workflows/`
3. `docs/quality/mechanical-gates.md`
4. `docs/security/agent-security.md`
5. Any relevant ADR in `docs/architecture/decisions/`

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
```

- [ ] **Step 2: Create documentation map**

Create `D:/projects-ai/docs/README.md` with this exact content:

```markdown
# Documentation Map

This directory is the durable knowledge base for agent-assisted software development.

## Core Documents

- `superpowers/specs/2026-06-23-enterprise-ai-agent-operating-model-design.md`: operating model design.
- `architecture/overview.md`: architecture overview and decision process.
- `architecture/decisions/`: architecture decision records.
- `workflows/`: repeatable delivery workflows.
- `quality/mechanical-gates.md`: required quality and evidence gates.
- `security/agent-security.md`: agent security and tool-use rules.
- `operations/release-change-management.md`: release, rollback, and change management rules.
- `plans/`: temporary or task-specific implementation plans.

## Repository Truth Rule

Chat history is working context, not durable truth.

Promote durable decisions, workflow rules, architecture constraints, security requirements, and operational knowledge into this documentation tree.
```

- [ ] **Step 3: Verify files exist**

Run:

```powershell
Test-Path D:/projects-ai/AGENTS.md
Test-Path D:/projects-ai/docs/README.md
```

Expected:

```text
True
True
```

- [ ] **Step 4: Commit**

Run:

```powershell
git -C D:/projects-ai add AGENTS.md docs/README.md
git -C D:/projects-ai commit -m "docs: add agent guide and documentation map"
```

Expected: commit succeeds.

## Task 3: Architecture Documentation And First ADR

**Files:**

- Create: `D:/projects-ai/docs/architecture/overview.md`
- Create: `D:/projects-ai/docs/architecture/decisions/ADR-0001-repo-based-agent-harness.md`

- [ ] **Step 1: Create architecture overview**

Create `D:/projects-ai/docs/architecture/overview.md` with this exact content:

```markdown
# Architecture Overview

This repository starts with a repo-based agent harness.

The harness is not a custom runtime. It is a set of durable repository conventions that guide agent work:

- `AGENTS.md` provides the short entry point.
- `docs/workflows/` defines repeatable workflows.
- `docs/quality/` defines mechanical gates.
- `docs/security/` defines security and approval constraints.
- `.agents/` contains machine-readable role and risk policies.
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
```

- [ ] **Step 2: Create ADR-0001**

Create `D:/projects-ai/docs/architecture/decisions/ADR-0001-repo-based-agent-harness.md` with this exact content:

```markdown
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
```

- [ ] **Step 3: Verify ADR link target**

Run:

```powershell
Test-Path D:/projects-ai/docs/architecture/decisions/ADR-0001-repo-based-agent-harness.md
```

Expected:

```text
True
```

- [ ] **Step 4: Commit**

Run:

```powershell
git -C D:/projects-ai add docs/architecture
git -C D:/projects-ai commit -m "docs: document repo-based agent harness architecture"
```

Expected: commit succeeds.

## Task 4: Workflow Playbooks

**Files:**

- Create: `D:/projects-ai/docs/workflows/feature-delivery.md`
- Create: `D:/projects-ai/docs/workflows/bugfix-incident.md`
- Create: `D:/projects-ai/docs/workflows/architecture-decision.md`

- [ ] **Step 1: Create Feature Delivery workflow**

Create `D:/projects-ai/docs/workflows/feature-delivery.md` with this exact content:

```markdown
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
```

- [ ] **Step 2: Create Bugfix / Incident workflow**

Create `D:/projects-ai/docs/workflows/bugfix-incident.md` with this exact content:

```markdown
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
```

- [ ] **Step 3: Create Architecture Decision workflow**

Create `D:/projects-ai/docs/workflows/architecture-decision.md` with this exact content:

```markdown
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
```

- [ ] **Step 4: Verify workflow files**

Run:

```powershell
Get-ChildItem D:/projects-ai/docs/workflows -File | Select-Object -ExpandProperty Name
```

Expected output includes:

```text
architecture-decision.md
bugfix-incident.md
feature-delivery.md
```

- [ ] **Step 5: Commit**

Run:

```powershell
git -C D:/projects-ai add docs/workflows
git -C D:/projects-ai commit -m "docs: add core agent workflow playbooks"
```

Expected: commit succeeds.

## Task 5: Policies And Quality Gates

**Files:**

- Create: `D:/projects-ai/.agents/roles.json`
- Create: `D:/projects-ai/.agents/risk-policy.json`
- Create: `D:/projects-ai/docs/quality/mechanical-gates.md`
- Create: `D:/projects-ai/docs/security/agent-security.md`

- [ ] **Step 1: Create role policy**

Create `D:/projects-ai/.agents/roles.json` with this exact content:

```json
{
  "version": 1,
  "roles": {
    "analyst": {
      "purpose": "Clarify requirements, acceptance criteria, and initial risk.",
      "may_edit_code": false,
      "primary_inputs": ["request", "product_context", "docs"]
    },
    "planner_architect": {
      "purpose": "Create implementation plans and identify architecture risk.",
      "may_edit_code": false,
      "primary_inputs": ["requirements", "docs", "architecture_decisions", "source_readonly"]
    },
    "builder": {
      "purpose": "Implement approved scoped changes.",
      "may_edit_code": true,
      "must_not_be_sole_primary_test_author": true,
      "primary_inputs": ["approved_plan", "docs", "source"]
    },
    "test_designer": {
      "purpose": "Write or review primary tests from specification and domain behavior.",
      "may_edit_code": false,
      "may_edit_tests": true,
      "should_start_from_builder_diff": false,
      "primary_inputs": ["requirements", "acceptance_criteria", "specifications", "adrs", "reproduction_steps", "domain_rules"]
    },
    "reviewer": {
      "purpose": "Review code, tests, architecture, security, and risk.",
      "may_edit_code": false,
      "primary_inputs": ["diff", "plan", "tests", "docs"]
    },
    "qa_verification": {
      "purpose": "Run checks and report evidence.",
      "may_edit_code": false,
      "primary_inputs": ["plan", "diff", "verification_commands"]
    },
    "release_change": {
      "purpose": "Prepare PR, changelog, migration, rollback, and release notes.",
      "may_edit_code": false,
      "primary_inputs": ["diff", "verification_evidence", "release_context"]
    }
  }
}
```

- [ ] **Step 2: Create risk policy**

Create `D:/projects-ai/.agents/risk-policy.json` with this exact content:

```json
{
  "version": 1,
  "planning_required_for_all_work": true,
  "risk_levels": {
    "low": {
      "approval_before_implementation": false,
      "approval_before_merge": true,
      "plan_required": "short",
      "examples": ["documentation update", "minor localized fix", "test addition"]
    },
    "medium": {
      "approval_before_implementation": true,
      "approval_before_merge": true,
      "plan_required": "visible",
      "examples": ["multi-module change", "public API behavior change", "build change", "dependency change"]
    },
    "high": {
      "approval_before_implementation": true,
      "approval_before_merge": true,
      "plan_required": "formal",
      "additional_artifacts": ["ADR", "security review", "migration plan", "release plan"],
      "examples": ["auth change", "production data change", "infrastructure change", "architecture decision", "compliance-relevant change"]
    }
  },
  "human_owned_actions": [
    "merge_to_protected_branch",
    "release",
    "deploy",
    "access_secrets",
    "mutate_production_data",
    "approve_high_risk_plan"
  ]
}
```

- [ ] **Step 3: Create mechanical gates doc**

Create `D:/projects-ai/docs/quality/mechanical-gates.md` with this exact content:

```markdown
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
```

- [ ] **Step 4: Create security doc**

Create `D:/projects-ai/docs/security/agent-security.md` with this exact content:

```markdown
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
```

- [ ] **Step 5: Validate JSON files**

Run:

```powershell
Get-Content -Raw D:/projects-ai/.agents/roles.json | ConvertFrom-Json | Out-Null
Get-Content -Raw D:/projects-ai/.agents/risk-policy.json | ConvertFrom-Json | Out-Null
```

Expected: no output and no JSON parse error.

- [ ] **Step 6: Commit**

Run:

```powershell
git -C D:/projects-ai add .agents docs/quality docs/security
git -C D:/projects-ai commit -m "docs: add agent role and risk policies"
```

Expected: commit succeeds.

## Task 6: Operations, Plans, PR Template, And Verify Script

**Files:**

- Create: `D:/projects-ai/docs/operations/release-change-management.md`
- Create: `D:/projects-ai/docs/plans/README.md`
- Create: `D:/projects-ai/.github/pull_request_template.md`
- Create: `D:/projects-ai/scripts/verify.ps1`

- [ ] **Step 1: Create release/change management doc**

Create `D:/projects-ai/docs/operations/release-change-management.md` with this exact content:

```markdown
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
```

- [ ] **Step 2: Create plans README**

Create `D:/projects-ai/docs/plans/README.md` with this exact content:

```markdown
# Plans

This directory stores task-specific plans.

## Rule

Plans are working artifacts. Durable decisions must be promoted into stable docs.

Promote:

- Architecture decisions to `docs/architecture/decisions/`
- Workflow changes to `docs/workflows/`
- Security rules to `docs/security/`
- Quality gates to `docs/quality/`
- Operational procedures to `docs/operations/`
```

- [ ] **Step 3: Create PR template**

Create `D:/projects-ai/.github/pull_request_template.md` with this exact content:

```markdown
## Summary

- 

## Risk Level

- [ ] Low
- [ ] Medium
- [ ] High

## Plan

Link or paste the approved plan:

## Test Design

- [ ] Primary acceptance tests were authored or reviewed independently from the Builder Agent.
- [ ] Tests validate specification or expected behavior rather than implementation details.
- [ ] Ambiguous requirements were raised instead of silently guessed.

## Verification Evidence

Commands run:

```text

```

Results:

```text

```

## Documentation

- [ ] Docs updated
- [ ] ADR updated or not needed
- [ ] Security notes updated or not needed
- [ ] Release/rollback notes updated or not needed

## Remaining Risks

- 
```

- [ ] **Step 4: Create verification script**

Create `D:/projects-ai/scripts/verify.ps1` with this exact content:

```powershell
$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
Set-Location $repoRoot

Write-Host "== Enterprise Agent Harness Verification =="

$requiredPaths = @(
  'AGENTS.md',
  'docs/README.md',
  'docs/architecture/overview.md',
  'docs/architecture/decisions/ADR-0001-repo-based-agent-harness.md',
  'docs/workflows/feature-delivery.md',
  'docs/workflows/bugfix-incident.md',
  'docs/workflows/architecture-decision.md',
  'docs/quality/mechanical-gates.md',
  'docs/security/agent-security.md',
  'docs/operations/release-change-management.md',
  'docs/plans/README.md',
  '.agents/roles.json',
  '.agents/risk-policy.json',
  '.github/pull_request_template.md'
)

foreach ($path in $requiredPaths) {
  if (-not (Test-Path $path)) {
    throw "Missing required harness file: $path"
  }
}

Get-Content -Raw '.agents/roles.json' | ConvertFrom-Json | Out-Null
Get-Content -Raw '.agents/risk-policy.json' | ConvertFrom-Json | Out-Null

$qualityDoc = Get-Content -Raw 'docs/quality/mechanical-gates.md'
if ($qualityDoc -notmatch 'Independent Test Design Gate') {
  throw 'Quality gates must include Independent Test Design Gate.'
}

$agentsGuide = Get-Content -Raw 'AGENTS.md'
if ($agentsGuide -notmatch 'The agent that writes production code must not be the sole author') {
  throw 'AGENTS.md must include role separation for code and primary tests.'
}

Write-Host "All harness files are present and policy JSON is valid."
```

- [ ] **Step 5: Run verification**

Run:

```powershell
powershell -ExecutionPolicy Bypass -File D:/projects-ai/scripts/verify.ps1
```

Expected output includes:

```text
== Enterprise Agent Harness Verification ==
All harness files are present and policy JSON is valid.
```

- [ ] **Step 6: Commit**

Run:

```powershell
git -C D:/projects-ai add docs/operations docs/plans .github scripts
git -C D:/projects-ai commit -m "chore: add harness verification and PR evidence template"
```

Expected: commit succeeds.

## Task 7: Final Validation

**Files:**

- Validate all files created in previous tasks.

- [ ] **Step 1: Run harness verification**

Run:

```powershell
powershell -ExecutionPolicy Bypass -File D:/projects-ai/scripts/verify.ps1
```

Expected output includes:

```text
All harness files are present and policy JSON is valid.
```

- [ ] **Step 2: Check Git status**

Run:

```powershell
git -C D:/projects-ai status --short
```

Expected: no output.

- [ ] **Step 3: Review commit history**

Run:

```powershell
git -C D:/projects-ai log --oneline --max-count 6
```

Expected: output includes commits for repository hygiene, agent guide, architecture docs, workflows, policies, and verification.

