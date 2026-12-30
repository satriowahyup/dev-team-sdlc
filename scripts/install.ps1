<#
.SYNOPSIS
  Install dev-team-sdlc skills globally or into a specific project across AI coding tools.

.EXAMPLE
  # Install globally for Antigravity (recommended default on Windows, uses Junction — no admin needed)
  .\scripts\install.ps1 -Target antigravity

.EXAMPLE
  # Install globally across Antigravity, Codex, Claude Code, and Cursor
  .\scripts\install.ps1 -Target all

.EXAMPLE
  # Install into a specific project's .agents/skills/
  .\scripts\install.ps1 -Target project -ProjectPath "D:\Projects\my-app"
#>

param(
  [ValidateSet('antigravity', 'codex', 'claude', 'cursor', 'project', 'all')]
  [string]$Target = 'antigravity',

  [string]$ProjectPath = '',

  [switch]$Copy
)

$ErrorActionPreference = 'Stop'

$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$SkillsSrc = Join-Path $RepoRoot 'skills'
$SkillDirs = Get-ChildItem -Path $SkillsSrc -Directory

function Link-Or-CopyDir {
  param(
    [string]$Source,
    [string]$Destination
  )

  $Parent = Split-Path -Parent $Destination
  if (-not (Test-Path $Parent)) {
    New-Item -ItemType Directory -Path $Parent -Force | Out-Null
  }

  if (Test-Path $Destination) {
    $Item = Get-Item $Destination -Force
    if ($Item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
      cmd /c rmdir "$Destination" | Out-Null
    } else {
      Remove-Item -Path $Destination -Recurse -Force
    }
  }

  if ($Copy) {
    Copy-Item -Path $Source -Destination $Destination -Recurse -Force
    Write-Host "  [COPIED] $Destination"
  } else {
    New-Item -ItemType Junction -Path $Destination -Target $Source | Out-Null
    Write-Host "  [LINKED] $Destination -> $Source"
  }
}

function Install-SkillsToDir {
  param([string]$DestSkillsRoot)
  foreach ($Dir in $SkillDirs) {
    $Dest = Join-Path $DestSkillsRoot $Dir.Name
    Link-Or-CopyDir -Source $Dir.FullName -Destination $Dest
  }
}

function Install-Target {
  param([string]$Name)

  switch ($Name) {
    'antigravity' {
      Write-Host "`nInstalling plugin for Antigravity (global)..." -ForegroundColor Cyan
      $Dest = Join-Path $env:USERPROFILE '.gemini\config\plugins\dev-team-sdlc'
      Link-Or-CopyDir -Source $RepoRoot -Destination $Dest
    }
    'codex' {
      Write-Host "`nInstalling skills for OpenAI Codex (global ~/.agents/skills)..." -ForegroundColor Cyan
      $Dest = Join-Path $env:USERPROFILE '.agents\skills'
      Install-SkillsToDir -DestSkillsRoot $Dest
    }
    'claude' {
      Write-Host "`nInstalling skills for Claude Code (global ~/.claude/skills)..." -ForegroundColor Cyan
      $Dest = Join-Path $env:USERPROFILE '.claude\skills'
      Install-SkillsToDir -DestSkillsRoot $Dest
    }
    'cursor' {
      Write-Host "`nInstalling skills for Cursor (global ~/.cursor/skills)..." -ForegroundColor Cyan
      $Dest = Join-Path $env:USERPROFILE '.cursor\skills'
      Install-SkillsToDir -DestSkillsRoot $Dest
    }
    'project' {
      if ([string]::IsNullOrWhiteSpace($ProjectPath)) {
        throw "Please provide -ProjectPath when using -Target project."
      }
      $ResolvedProject = (Resolve-Path $ProjectPath).Path
      Write-Host "`nInstalling skills into project: $ResolvedProject" -ForegroundColor Cyan
      $DestSkills = Join-Path $ResolvedProject '.agents\skills'
      Install-SkillsToDir -DestSkillsRoot $DestSkills

      $ProjectAgentsMd = Join-Path $ResolvedProject 'AGENTS.md'
      if (-not (Test-Path $ProjectAgentsMd)) {
        Copy-Item -Path (Join-Path $RepoRoot 'AGENTS.md') -Destination $ProjectAgentsMd
        Write-Host "  [COPIED] $ProjectAgentsMd"
      } else {
        Write-Host "  [SKIPPED] $ProjectAgentsMd already exists (merge rules from dev-team-sdlc/AGENTS.md manually if desired)." -ForegroundColor Yellow
      }
    }
  }
}

if ($Target -eq 'all') {
  Install-Target 'antigravity'
  Install-Target 'codex'
  Install-Target 'claude'
  Install-Target 'cursor'
} else {
  Install-Target $Target
}

Write-Host "`nDone! dev-team-sdlc installation complete." -ForegroundColor Green
