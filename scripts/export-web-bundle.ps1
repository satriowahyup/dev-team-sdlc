<#
.SYNOPSIS
  Export a single Markdown knowledge bundle for web chat platforms
  (ChatGPT Projects, Custom GPT, Claude.ai Projects, Gemini Gems).

.EXAMPLE
  .\scripts\export-web-bundle.ps1
#>

$ErrorActionPreference = 'Stop'

$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$DistDir = Join-Path $RepoRoot 'dist'
$OutFile = Join-Path $DistDir 'dev-team-sdlc-web-bundle.md'

if (-not (Test-Path $DistDir)) {
  New-Item -ItemType Directory -Path $DistDir -Force | Out-Null
}

$Parts = New-Object System.Collections.Generic.List[string]
$Parts.Add("# Dev Team SDLC — Combined Knowledge Bundle")
$Parts.Add("")
$Parts.Add("> Upload this file into ChatGPT Projects, Custom GPT Knowledge, Claude.ai Projects, or Gemini Gems.")
$Parts.Add("")
$Parts.Add("---")
$Parts.Add("")
$Parts.Add((Get-Content -Path (Join-Path $RepoRoot 'AGENTS.md') -Raw))
$Parts.Add("")
$Parts.Add("---")
$Parts.Add("")
$Parts.Add((Get-Content -Path (Join-Path $RepoRoot 'references\default-stack.md') -Raw))

$SkillOrder = @(
  'sdlc-orchestrator',
  'product-manager',
  'system-architect',
  'ui-ux-engineer',
  'project-manager',
  'fullstack-engineer',
  'ai-engineer',
  'qa-engineer',
  'devops-engineer',
  'cybersecurity-engineer'
)

foreach ($Skill in $SkillOrder) {
  $SkillFile = Join-Path $RepoRoot "skills\$Skill\SKILL.md"
  if (Test-Path $SkillFile) {
    $Parts.Add("")
    $Parts.Add("---")
    $Parts.Add("")
    $Parts.Add("## Skill: $Skill")
    $Parts.Add("")
    $Parts.Add((Get-Content -Path $SkillFile -Raw))
  }
}

[System.IO.File]::WriteAllText($OutFile, ($Parts -join "`n"), [System.Text.UTF8Encoding]::new($false))
Write-Host "Exported web bundle to: $OutFile" -ForegroundColor Green
