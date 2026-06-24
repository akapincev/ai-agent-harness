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
  'docs/operations/agent-invocation-rules.md',
  'docs/operations/release-change-management.md',
  'docs/plans/README.md',
  '.agents/roles.json',
  '.agents/risk-policy.json',
  '.codex/agents/analyst.toml',
  '.codex/agents/planner-architect.toml',
  '.codex/agents/builder.toml',
  '.codex/agents/test-designer.toml',
  '.codex/agents/reviewer.toml',
  '.codex/agents/qa-verification.toml',
  '.codex/agents/release-change.toml',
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

$codexAgentFiles = Get-ChildItem '.codex/agents' -Filter '*.toml'
if ($codexAgentFiles.Count -lt 7) {
  throw 'Expected at least 7 Codex custom agent files under .codex/agents.'
}

Write-Host "All harness files are present and policy JSON is valid."
