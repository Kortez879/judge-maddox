param(
    [string]$ClaudeHome = "$HOME\.claude"
)

$ErrorActionPreference = 'Stop'

$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$CommandsDir = Join-Path $ClaudeHome 'commands'
$MaddoxDir = Join-Path $ClaudeHome 'maddox'

New-Item -ItemType Directory -Force -Path $CommandsDir | Out-Null
New-Item -ItemType Directory -Force -Path $MaddoxDir | Out-Null

Copy-Item -LiteralPath (Join-Path $RepoRoot 'commands\judge-maddox.md') -Destination (Join-Path $CommandsDir 'judge-maddox.md') -Force
Copy-Item -LiteralPath (Join-Path $RepoRoot 'maddox\*') -Destination $MaddoxDir -Recurse -Force

Write-Host "Installed Judge Maddox into $ClaudeHome"
