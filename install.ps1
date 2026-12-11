[CmdletBinding()]
param(
    [switch]$Tandem
)

$ErrorActionPreference = "Stop"

Write-Host "Installazione di CIPO-METHOD e CIPO-AUDIT in corso..." -ForegroundColor Cyan

$baseUrl = "https://raw.githubusercontent.com/Ste-CipoDev/CIPO-Method/main"
$skills = @("cipo-method", "cipo-audit")
$geminiRoot = "$env:USERPROFILE\.gemini\config\skills"
$claudeRoot = "$env:USERPROFILE\.claude\skills"
$agentsRoot = "$env:USERPROFILE\.agents\skills"

foreach ($skill in $skills) {
    $destSkills = Join-Path $geminiRoot $skill
    New-Item -ItemType Directory -Force -Path $destSkills | Out-Null
    $destFile = Join-Path $destSkills "SKILL.md"
    $localFile = ".\skills\$skill\SKILL.md"

    # Installazione da file locale se eseguito da repo clonato, altrimenti da GitHub
    if (Test-Path $localFile) {
        Copy-Item -Force $localFile -Destination $destFile
    } else {
        Invoke-RestMethod -Uri "$baseUrl/skills/$skill/SKILL.md" -OutFile $destFile
    }

    # Rilevamento automatico di Claude Code e Open Agents su Windows
    if (Test-Path $claudeRoot) {
        $destClaude = Join-Path $claudeRoot $skill
        New-Item -ItemType Directory -Force -Path $destClaude | Out-Null
        Copy-Item -Force $destFile -Destination (Join-Path $destClaude "SKILL.md")
        Write-Host "Skill sincronizzata in: $destClaude\" -ForegroundColor Green
    }

    if (Test-Path $agentsRoot) {
        $destAgents = Join-Path $agentsRoot $skill
        New-Item -ItemType Directory -Force -Path $destAgents | Out-Null
        Copy-Item -Force $destFile -Destination (Join-Path $destAgents "SKILL.md")
        Write-Host "Skill sincronizzata in: $destAgents\" -ForegroundColor Green
    }
}

Write-Host "CIPO-METHOD e CIPO-AUDIT installati con successo!" -ForegroundColor Green

if ($Tandem) {
    Write-Host "Installazione combinata Tandem: installazione di C.I.P.O. (cipo-dev) in corso..." -ForegroundColor Cyan
    $devScript = "https://raw.githubusercontent.com/Ste-CipoDev/CIPO-Dev/main/install.ps1"
    Invoke-RestMethod -Uri $devScript | Invoke-Expression
}
