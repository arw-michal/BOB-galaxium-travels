#!/usr/bin/env pwsh
# setup-demo-environment.ps1
#
# Tworzy srodowisko "demo" w GitHub dla polityki P5 (kontrolowane wydanie).
# Required reviewer: Dawid (dawid.l.ops.bob@wp.pl) - DevOps/Operator
#
# Uzycie:
#   $env:GITHUB_TOKEN = "ghp_..."
#   .\scripts\setup-demo-environment.ps1

param(
    [string]$Token  = $env:GITHUB_TOKEN,
    [string]$Owner  = "arw-michal",
    [string]$Repo   = "BOB-galaxium-travels",
    [string]$EnvName = "demo"
)

if (-not $Token) {
    Write-Error "Brak GITHUB_TOKEN. Ustaw: `$env:GITHUB_TOKEN = 'ghp_...'"
    exit 1
}

$headers = @{
    "Authorization"        = "Bearer $Token"
    "Accept"               = "application/vnd.github+json"
    "X-GitHub-Api-Version" = "2022-11-28"
}

$baseUrl = "https://api.github.com/repos/$Owner/$Repo"

Write-Host "T5 - Konfiguracja srodowiska 'demo' dla polityki P5" -ForegroundColor Cyan
Write-Host "Repozytorium: $Owner/$Repo" -ForegroundColor Cyan
Write-Host ""

# 1. Sprawdz czy srodowisko juz istnieje
Write-Host "Sprawdzam istniejace srodowiska..." -ForegroundColor Yellow
try {
    $existing = Invoke-RestMethod -Uri "$baseUrl/environments" -Headers $headers -ErrorAction Stop
    $existingEnv = $existing.environments | Where-Object { $_.name -eq $EnvName }
    if ($existingEnv) {
        Write-Host "Srodowisko '$EnvName' juz istnieje (id: $($existingEnv.id))" -ForegroundColor Green
    } else {
        Write-Host "Srodowisko '$EnvName' nie istnieje - zostanie utworzone" -ForegroundColor Yellow
    }
} catch {
    Write-Warning "Nie udalo sie sprawdzic srodowisk: $($_.Exception.Message)"
}

# 2. Utworz / zaktualizuj srodowisko "demo"
# UWAGA: reviewers wymaga user ID (number), nie loginu.
# Aby pobrac ID Dawida:
#   Invoke-RestMethod "https://api.github.com/users/<login-dawida>" -Headers $headers
# Uzupelnij $DawidUserId po ustaleniu loginu GitHub Dawida.
$DawidUserId = 0  # <- zastap prawdziwym ID konta GitHub Dawida

Write-Host ""
Write-Host "Tworze srodowisko '$EnvName'..." -ForegroundColor Yellow

$reviewers = @()
if ($DawidUserId -gt 0) {
    $reviewers = @(@{ type = "User"; id = $DawidUserId })
    Write-Host "Required reviewer: Dawid (user_id=$DawidUserId)" -ForegroundColor Cyan
} else {
    Write-Host "UWAGA: DawidUserId = 0 - srodowisko bez required reviewer." -ForegroundColor Yellow
    Write-Host "Dodaj reviewera recznie: https://github.com/$Owner/$Repo/settings/environments" -ForegroundColor Yellow
}

$envBody = @{
    wait_timer              = 0
    prevent_self_review     = $false
    reviewers               = $reviewers
    deployment_branch_policy = $null
} | ConvertTo-Json -Depth 5

try {
    $result = Invoke-RestMethod `
        -Uri "$baseUrl/environments/$EnvName" `
        -Method PUT `
        -Headers $headers `
        -ContentType "application/json" `
        -Body $envBody `
        -ErrorAction Stop

    Write-Host ""
    Write-Host "Srodowisko '$EnvName' utworzone/zaktualizowane" -ForegroundColor Green
    Write-Host "URL: $($result.html_url)" -ForegroundColor Gray

    if ($DawidUserId -eq 0) {
        Write-Host ""
        Write-Host "NASTEPNY KROK: Dodaj required reviewers przez GitHub UI:" -ForegroundColor Cyan
        Write-Host "  https://github.com/$Owner/$Repo/settings/environments" -ForegroundColor White
        Write-Host "  -> $EnvName -> Required reviewers -> dodaj login Dawida" -ForegroundColor White
    } else {
        Write-Host ""
        Write-Host "Required reviewer Dawid (id=$DawidUserId) dodany." -ForegroundColor Green
        Write-Host "Sprawdz: https://github.com/$Owner/$Repo/settings/environments" -ForegroundColor Gray
    }
} catch {
    Write-Error "Blad tworzenia srodowiska: $($_.Exception.Message)"
    Write-Host ""
    Write-Host "Alternatywa - GitHub UI (recznie):" -ForegroundColor Yellow
    Write-Host "1. Otworz: https://github.com/$Owner/$Repo/settings/environments" -ForegroundColor White
    Write-Host "2. Kliknij 'New environment'" -ForegroundColor White
    Write-Host "3. Nazwa: $EnvName" -ForegroundColor White
    Write-Host "4. Required reviewers: dodaj login GitHub Dawida" -ForegroundColor White
    Write-Host "5. Zapisz" -ForegroundColor White
}
