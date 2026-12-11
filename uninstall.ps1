# Script di disinstallazione completa di CIPO-METHOD e CIPO-AUDIT per Google Antigravity e ambienti agentici
$ErrorActionPreference = "Stop"

Write-Host "Rimozione di CIPO-METHOD e CIPO-AUDIT in corso..." -ForegroundColor Yellow

$roots = @(
    "$env:USERPROFILE\.gemini\config\skills",
    "$env:USERPROFILE\.claude\skills",
    "$env:USERPROFILE\.agents\skills"
)
$skills = @("cipo-method", "cipo-audit")
$rimosso = $false

foreach ($root in $roots) {
    foreach ($skill in $skills) {
        $target = Join-Path $root $skill
        if (Test-Path $target) {
            Remove-Item -Recurse -Force $target
            Write-Host "Rimossa skill: $target" -ForegroundColor Cyan
            $rimosso = $true
        }
    }
}

if ($rimosso) {
    Write-Host "CIPO-METHOD e CIPO-AUDIT sono stati rimossi con successo dal sistema." -ForegroundColor Green
} else {
    Write-Host "Nessuna installazione trovata nel percorso dell'utente." -ForegroundColor Gray
}
