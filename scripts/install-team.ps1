[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Update
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$copilotHome = if ($env:COPILOT_HOME) { $env:COPILOT_HOME } else { Join-Path $HOME '.copilot' }
$agentNames = @(
    'amg-powerbi-expert',
    'amg-databricks-engineer',
    'amg-mongodb-expert',
    'amg-dba-expert',
    'amg-code-reviewer',
    'amg-cicd-expert',
    'amg-orchestrator',
    'amg-decision-maker',
    'amg-debate-judge'
)
$files = @(
    foreach ($name in $agentNames) {
        @{
            Source = Join-Path $root "agents\$name.agent.md"
            Target = Join-Path $copilotHome "agents\$name.agent.md"
        }
    }
    @{
        Source = Join-Path $root 'skills\amg-decision-debate\SKILL.md'
        Target = Join-Path $copilotHome 'skills\amg-decision-debate\SKILL.md'
    }
    $refRoot = Join-Path $root 'skills\amg-expert-references'
    foreach ($f in Get-ChildItem -LiteralPath $refRoot -Recurse -File) {
        $rel = $f.FullName.Substring($refRoot.Length).TrimStart('\')
        @{
            Source = $f.FullName
            Target = Join-Path $copilotHome "skills\amg-expert-references\$rel"
        }
    }
)

foreach ($file in $files) {
    if (-not (Test-Path -LiteralPath $file.Source -PathType Leaf)) {
        throw "Source file is missing: $($file.Source)"
    }
    if (Test-Path -LiteralPath $file.Target) {
        if (-not (Test-Path -LiteralPath $file.Target -PathType Leaf)) {
            throw "Target is not a file: $($file.Target)"
        }
        $sourceHash = (Get-FileHash -LiteralPath $file.Source -Algorithm SHA256).Hash
        $targetHash = (Get-FileHash -LiteralPath $file.Target -Algorithm SHA256).Hash
        if ($sourceHash -ne $targetHash -and -not $Update) {
            throw "Different target exists: $($file.Target). Review it before rerunning with -Update."
        }
    }
}

foreach ($file in $files) {
    $targetDir = Split-Path -Parent $file.Target
    if ($PSCmdlet.ShouldProcess($file.Target, 'Install AMG team file')) {
        if (-not (Test-Path -LiteralPath $targetDir -PathType Container)) {
            New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
        }
        Copy-Item -LiteralPath $file.Source -Destination $file.Target -Force
        Write-Output "Installed $($file.Target)"
    }
}
