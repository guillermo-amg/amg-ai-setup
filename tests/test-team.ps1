[CmdletBinding()]
param(
    [switch]$Installed
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$copilotHome = if ($env:COPILOT_HOME) { $env:COPILOT_HOME } else { Join-Path $HOME '.copilot' }
$names = @(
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

foreach ($name in $names) {
    $source = Join-Path $root "agents\$name.agent.md"
    if (-not (Test-Path -LiteralPath $source -PathType Leaf)) {
        throw "Missing agent: $source"
    }
    $text = Get-Content -LiteralPath $source -Raw
    if ($text -notmatch '(?s)\A---\r?\n(.+?)\r?\n---\r?\n') {
        throw "Invalid frontmatter: $source"
    }
    $frontmatter = $Matches[1]
    if ($frontmatter -notmatch "(?m)^name: $([regex]::Escape($name))\r?$" -or
        $frontmatter -notmatch '(?m)^description: .+\r?$' -or
        $frontmatter -notmatch '(?m)^include-custom-instructions: true\r?$') {
        throw "Invalid agent metadata: $source"
    }
    if ($Installed) {
        $target = Join-Path $copilotHome "agents\$name.agent.md"
        if (-not (Test-Path -LiteralPath $target -PathType Leaf) -or
            (Get-FileHash -LiteralPath $source).Hash -ne (Get-FileHash -LiteralPath $target).Hash) {
            throw "Agent installation missing or out of sync: $target"
        }
    }
}

$skill = Join-Path $root 'skills\amg-decision-debate\SKILL.md'
$text = Get-Content -LiteralPath $skill -Raw
if ($text -notmatch '(?m)^name: amg-decision-debate\r?$' -or
    $text -notmatch '(?m)^description: .+\r?$' -or
    $text -notmatch 'amg-debate-judge') {
    throw 'Debate skill metadata or judge reference is missing.'
}
foreach ($name in $names[0..5]) {
    $orchestrator = Get-Content -LiteralPath (Join-Path $root 'agents\amg-orchestrator.agent.md') -Raw
    if (-not $orchestrator.Contains($name)) {
        throw "Orchestrator does not reference $name."
    }
}
if ($Installed) {
    $target = Join-Path $copilotHome 'skills\amg-decision-debate\SKILL.md'
    if (-not (Test-Path -LiteralPath $target -PathType Leaf) -or
        (Get-FileHash -LiteralPath $skill).Hash -ne (Get-FileHash -LiteralPath $target).Hash) {
        throw "Debate skill installation missing or out of sync: $target"
    }
}
$refRoot = Join-Path $root 'skills\amg-expert-references'
$refSkill = Get-Content -LiteralPath (Join-Path $refRoot 'SKILL.md') -Raw
if ($refSkill -notmatch '(?m)^name: amg-expert-references\r?$' -or $refSkill -notmatch '(?m)^description: .+\r?$') {
    throw 'Reference skill metadata is missing.'
}
foreach ($f in Get-ChildItem -LiteralPath (Join-Path $refRoot 'references') -File) {
    if (-not $refSkill.Contains("references/$($f.Name)")) {
        throw "Reference skill does not list $($f.Name)."
    }
    if ((Get-Content -LiteralPath $f.FullName -Raw) -notmatch '(?m)^## Sources') {
        throw "Reference sheet lacks a Sources section: $($f.Name)"
    }
    if ($Installed) {
        $target = Join-Path $copilotHome "skills\amg-expert-references\references\$($f.Name)"
        if (-not (Test-Path -LiteralPath $target -PathType Leaf) -or
            (Get-FileHash -LiteralPath $f.FullName).Hash -ne (Get-FileHash -LiteralPath $target).Hash) {
            throw "Reference installation missing or out of sync: $target"
        }
    }
}
foreach ($name in $names[0..5]) {
    if ((Get-Content -LiteralPath (Join-Path $root "agents\$name.agent.md") -Raw) -notmatch 'amg-expert-references') {
        throw "$name does not point to the reference skill."
    }
}
Write-Output "Validated $($names.Count) agent profiles and the debate skill$(if ($Installed) { ', including personal copies' })."
