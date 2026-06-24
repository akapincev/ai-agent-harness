# Enterprise AI Agent Operating Model

Date: 2026-06-23
Status: Draft for user review

## Purpose

This operating model defines how AI agents should support enterprise-grade software development across multiple teams and projects.

The goal is not unrestricted agent autonomy. The goal is a controlled software delivery model where agents can plan, implement, verify, review, and document work while humans remain accountable for decisions, integration, and release.

Core principle:

> Agents execute. Humans approve. CI verifies. The repository remembers.

## Scope

This model is designed for professional software development in multi-project and team environments.

It covers:

- Agent roles and responsibilities
- Standard software delivery workflows
- Risk-based planning and approval gates
- Repository-based knowledge management
- Harness and tooling requirements
- Mechanical quality gates

It does not yet define:

- A full custom agent platform
- Vendor-specific runtime implementation
- Organization-specific compliance mappings
- Detailed CI implementation for a specific stack

## Design Approach

The selected approach is workflow-first with a lightweight team standard.

This means the model starts with repeatable delivery workflows, clear agent roles, repository documentation, and quality gates. A larger custom harness or platform can be introduced later once real workflow needs are proven.

This avoids two failure modes:

- A vague "agent does everything" model with unclear accountability
- A heavy platform project before the team understands the actual workflows

## Operating Layers

The model has four layers.

### Governance Layer

Defines rules, approval policies, security expectations, auditability, compliance concerns, and accountability.

Responsibilities:

- Risk classification
- Human approval rules
- Security and compliance constraints
- Audit evidence expectations
- Ownership of merge, release, deployment, secrets, and production data

### Workflow Layer

Defines repeatable software delivery workflows that agents and humans follow.

Initial workflows:

- Feature Delivery
- Bugfix / Incident Fix
- Refactoring
- Code Review / PR Review
- Release / Change Management
- Architecture Decision / ADR

### Agent Layer

Defines roles agents can perform. These roles may be separate agents, modes in a single agent, or steps in a harness-controlled workflow.

Initial roles:

- Intake / Analyst Agent
- Planner / Architect Agent
- Builder Agent
- Test Designer Agent
- Reviewer Agent
- QA / Verification Agent
- Release / Change Agent

### Execution Layer

Defines where and how work happens.

Execution surfaces:

- Repository
- Local IDE or Codex environment
- Isolated branches, worktrees, or sandboxes
- CI/CD
- Verification scripts
- Observability and logs

## Agent Roles

### Intake / Analyst Agent

Clarifies what should be built or fixed.

Responsibilities:

- Understand the request
- Identify missing requirements
- Draft acceptance criteria
- Classify initial risk
- Identify affected systems when possible

### Planner / Architect Agent

Translates requirements into a technical plan.

Responsibilities:

- Identify affected modules and boundaries
- Propose implementation steps
- Define test strategy
- Surface architecture risks
- Decide whether an ADR or human architecture review is needed

### Builder Agent

Implements approved work.

Responsibilities:

- Follow the plan
- Make scoped changes
- Match repository conventions
- Avoid writing the primary acceptance tests for its own implementation
- Add only narrow implementation-adjacent tests when explicitly allowed by the workflow
- Avoid unrelated refactors
- Record changed files and relevant decisions

### Test Designer Agent

Designs tests independently from the implementation.

The Test Designer Agent should start from the requirement, acceptance criteria, specifications, ADRs, and domain rules rather than from the Builder Agent's code changes. Its purpose is to test intended behavior, not to confirm the implementation.

Responsibilities:

- Write or update acceptance, integration, contract, or domain tests from the specification
- Identify missing or ambiguous acceptance criteria
- Avoid tailoring tests to the Builder Agent's implementation details
- Preserve a fresh-context review boundary from the Builder Agent
- Document any test assumptions that are not explicit in the specification
- Hand off test evidence and ambiguities to the Reviewer or QA / Verification Agent

### Reviewer Agent

Reviews independently.

Responsibilities:

- Look for bugs and regressions
- Check security and data-handling risks
- Check architecture boundary violations
- Identify missing tests
- Challenge unclear or overbroad changes

### QA / Verification Agent

Produces verification evidence.

Responsibilities:

- Run relevant checks
- Capture outputs
- Report failures honestly
- Explain skipped checks
- Confirm whether the change satisfies acceptance criteria

### Release / Change Agent

Prepares change communication and release artifacts.

Responsibilities:

- Draft PR descriptions
- Update changelogs
- Capture migration notes
- Identify rollback considerations
- Summarize release and monitoring notes

## Standard Workflows

### Feature Delivery

Purpose: Deliver a requested product or engineering capability.

Required elements:

- Requirement or user story
- Acceptance criteria
- Risk classification
- Plan
- Implementation
- Specification-based tests authored or reviewed independently from the implementation
- Review
- Verification evidence
- PR or change summary

### Bugfix / Incident Fix

Purpose: Fix incorrect behavior safely and prevent recurrence.

Required elements:

- Reproduction or evidence of the bug
- Root-cause hypothesis
- Minimal fix
- Regression test when practical, preferably authored from reproduction and expected behavior rather than the fix implementation
- Risk assessment
- Verification evidence

### Refactoring

Purpose: Improve structure without changing intended behavior.

Required elements:

- Explicit refactoring goal
- Scope boundary
- Before/after verification
- Existing or independently reviewed tests proving behavior preservation
- No unrelated feature changes

### Code Review / PR Review

Purpose: Independently assess a change before integration.

Required elements:

- Bug and regression review
- Security review where relevant
- Architecture review where relevant
- Test coverage review
- Clear findings ordered by severity

### Release / Change Management

Purpose: Prepare a change for safe integration and deployment.

Required elements:

- Changelog or release note
- Migration notes if needed
- Rollback considerations
- Feature flag or rollout notes if needed
- Post-release monitoring considerations

### Architecture Decision / ADR

Purpose: Make significant technical decisions explicit, reviewable, and durable.

Triggers:

- New module or service boundary
- New data model or persistence pattern
- Framework, library, or platform choice
- Security, authentication, deployment, or observability change
- Cross-team or multi-project impact
- Exception to existing architecture rules

Required elements:

- Context
- Constraints
- Options considered
- Decision
- Consequences
- Review approval
- ADR stored under `docs/architecture/decisions/`
- Mechanical rules derived where appropriate

## Planning And Approval Gates

Planning is mandatory for all agent work. Risk determines the formality and approval depth.

### Low Risk

Examples:

- Small local code changes
- Documentation updates
- Minor test additions
- Localized bug fixes with clear scope

Requirements:

- Short plan in the thread or PR comment
- Agent may execute after planning
- Human review before merge
- Relevant checks must pass or be explained

### Medium Risk

Examples:

- Multi-module changes
- Public API behavior changes
- Data model changes without production migration
- Build, dependency, or deployment-adjacent changes

Requirements:

- Visible plan before implementation
- Scope, affected modules, test strategy, and risks documented
- Human approval before implementation
- Review and verification before merge

### High Risk

Examples:

- Security or auth changes
- Payments or financial logic
- Secrets or production data
- Production migrations
- Infrastructure changes
- Architecture decisions
- Compliance-relevant changes

Requirements:

- Formal plan
- ADR, security review, migration plan, or release plan where relevant
- Human approval before implementation
- Human approval before integration or release
- Explicit rollback and monitoring notes

## Working Rights

Agents may modify code in controlled workspaces, but humans own approval, merge, release, and accountability.

Allowed for agents:

- Work in isolated branches, worktrees, or sandboxes
- Modify files within the approved scope
- Run verification commands
- Prepare commits
- Prepare pull requests
- Draft documentation and release notes

Reserved for humans or explicitly approved systems:

- Merge to protected branches
- Release and deployment
- Production data access or mutation
- Secret access
- Approval of high-risk plans
- Final accountability for delivered changes

## Repository Knowledge

The repository is the primary system of record. Chat history is a working surface, not durable truth.

Important knowledge must be stored in versioned files or an approved external system of record.

### `AGENTS.md`

`AGENTS.md` should be short and navigational.

It should include:

- Core rules for agents
- Links to relevant docs
- Build and test commands
- Risk and approval rules
- Where to find architecture, workflows, security, quality, and operations docs

It should not become a giant instruction file.

### Documentation Structure

Recommended structure:

```text
AGENTS.md
docs/
  architecture/
    overview.md
    decisions/
  workflows/
  security/
  quality/
  operations/
  plans/
scripts/
  verify.*
.agents/
.codex/
```

### Durable Knowledge Rules

- Architecture decisions go into ADRs.
- Workflow rules go into `docs/workflows/`.
- Security rules go into `docs/security/`.
- Quality rules go into `docs/quality/`.
- Operational knowledge goes into `docs/operations/`.
- Temporary plans may live in `docs/plans/`, but durable lessons should be promoted to stable docs.

## Harness Requirements

The harness is the controlled execution environment around agents.

It should provide:

- Workspace isolation
- Tool permissions
- Knowledge loading
- Execution logs
- Verification harness
- Guardrails
- Observability

### Workspace Isolation

Agents should not work directly on protected branches.

Acceptable isolation mechanisms:

- Feature branches
- Git worktrees
- Ephemeral sandboxes
- Cloud task workspaces

### Tool Permissions

Tools should be granted by role and risk level.

Examples:

- Reviewer agents need read, diff, and test tools.
- Builder agents need edit and test tools within scoped workspaces.
- Test Designer agents need requirement, specification, and test-editing tools, but should not inspect the Builder Agent's implementation before drafting primary acceptance tests unless the workflow explicitly allows it.
- Release agents need PR, changelog, and release-note tools.
- Deployment, secrets, and production data tools require explicit approval or should be unavailable by default.

### Knowledge Loading

Before acting, agents should load relevant context:

- `AGENTS.md`
- Workflow docs
- Architecture overview and ADRs
- Security and quality docs
- Project-specific commands and conventions
- Relevant source files

### Execution Logs

Each meaningful agent run should record:

- Goal
- Plan
- Risk classification
- Files changed
- Commands run
- Test and verification results
- Skipped checks and reasons
- Open risks

### Guardrails

The harness should block or require approval for:

- Secret access
- Production data changes
- Deployment actions
- Dangerous destructive commands
- Unauthorized architecture boundary changes
- High-risk implementation without approved plan

### Observability

Agent activity should be observable and reviewable.

Useful events:

- Plans
- Tool calls
- File edits
- Test runs
- Review findings
- Human approvals
- Handoffs between roles

## Mechanical Quality Gates

Documentation and process are not enough. Important rules should be mechanically verified wherever possible.

Recommended gates:

- Build gate
- Test gate
- Independent test design gate
- Typecheck and static analysis gate
- Lint and formatting gate
- Architecture gate
- Security gate
- Documentation gate
- Evidence gate

### Independent Test Design Gate

The agent that writes production code should not be the sole author of the primary tests that validate the change.

For feature, bugfix, and high-risk workflows:

- Primary acceptance tests should be authored or reviewed by a Test Designer Agent with fresh context.
- The Test Designer Agent should work from requirements, acceptance criteria, specifications, ADRs, reproduction steps, and domain rules.
- Tests should validate behavior and business intent, not implementation details.
- If the specification is ambiguous, the Test Designer Agent should raise the ambiguity instead of guessing silently.
- The Builder Agent may add narrow implementation-adjacent tests, but these do not replace independent specification-based tests.

### Architecture Gate

Architecture rules should be enforceable through tooling where practical.

Examples:

- Layer dependency rules
- Module boundary checks
- Public API rules
- Maximum file size or complexity thresholds
- Import restrictions

### Security Gate

Security checks should include:

- Secret scanning
- Dependency scanning
- Dangerous API detection
- Auth and permission review where relevant
- Input validation review where relevant

### Evidence Gate

Agents must provide evidence for completion.

Completion summaries should include:

- What changed
- What was verified
- Exact commands run
- Test results
- Checks not run and why
- Remaining risks or follow-ups

## Initial Implementation Shape

The first implementation should be repo-based, not a custom platform.

Initial artifacts:

- `AGENTS.md`
- `docs/workflows/`
- `docs/architecture/decisions/`
- `docs/security/`
- `docs/quality/`
- `docs/operations/`
- `scripts/verify.*`
- PR template
- CI gates
- Optional `.agents/` and `.codex/` configuration

This creates a practical operating model that can be applied to real projects and later evolved into a more centralized harness or platform.

## Open Questions

These should be resolved during implementation planning:

- Which project stack should be used for the first pilot?
- Which CI system should enforce the first mechanical gates?
- What should the first `scripts/verify.*` command include?
- Should `.agents/` or `.codex/` be the primary local configuration folder?
- Which workflow should be piloted first: Feature Delivery, Bugfix, or ADR?
