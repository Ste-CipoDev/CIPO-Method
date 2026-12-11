# Script di aggiornamento automatico per CIPO-METHOD e CIPO-AUDIT
$ErrorActionPreference = "Stop"

Write-Host "Verifica e aggiornamento di CIPO-METHOD e CIPO-AUDIT in corso..." -ForegroundColor Cyan

$baseUrl = "https://raw.githubusercontent.com/Ste-CipoDev/CIPO-Method/main"
$skills = @("cipo-method", "cipo-audit")
$geminiRoot = "$env:USERPROFILE\.gemini\config\skills"
$claudeRoot = "$env:USERPROFILE\.claude\skills"
$agentsRoot = "$env:USERPROFILE\.agents\skills"

try {
    foreach ($skill in $skills) {
        $destSkills = Join-Path $geminiRoot $skill
        New-Item -ItemType Directory -Force -Path $destSkills | Out-Null
        $destFile = Join-Path $destSkills "SKILL.md"
        $localFile = ".\skills\$skill\SKILL.md"

        if (Test-Path $localFile) {
            Write-Host "Aggiornamento $skill dai file locali del repository..." -ForegroundColor Yellow
            Copy-Item -Force $localFile -Destination $destFile
        } else {
            Write-Host "Download $skill da GitHub (Ste-CipoDev/CIPO-Method)..." -ForegroundColor Yellow
            Invoke-RestMethod -Uri "$baseUrl/skills/$skill/SKILL.md" -OutFile $destFile
        }

        if (Test-Path $claudeRoot) {
            $claudeSkill = Join-Path $claudeRoot $skill
            New-Item -ItemType Directory -Force -Path $claudeSkill | Out-Null
            Copy-Item -Force $destFile -Destination (Join-Path $claudeSkill "SKILL.md")
            Write-Host "Skill aggiornata in: $claudeSkill\" -ForegroundColor Green
        }

        if (Test-Path $agentsRoot) {
            $agentsSkill = Join-Path $agentsRoot $skill
            New-Item -ItemType Directory -Force -Path $agentsSkill | Out-Null
            Copy-Item -Force $destFile -Destination (Join-Path $agentsSkill "SKILL.md")
            Write-Host "Skill aggiornata in: $agentsSkill\" -ForegroundColor Green
        }
    }

    Write-Host "CIPO-METHOD e CIPO-AUDIT aggiornati con successo all'ultima versione!" -ForegroundColor Green
} catch {
    Write-Host "Errore durante l'aggiornamento: $_" -ForegroundColor Red
}
