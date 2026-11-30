#!/usr/bin/env pwsh
# setup-demo-environment.ps1
#
# Skrypt tworzy środowisko 'demo' w GitHub z required reviewers dla polityki P5.
# Uruchom raz po ustawieniu GITHUB_TOKEN z odpowiednimi uprawnieniami.
#
# Wymagania:
#   - GITHUB_TOKEN z prawami: repo (lub environments:write)
#   - Konto GitHub: arw-michal
#   - Repozytorium: arw-michal/BOB-galaxium-travels
#
# Użycie:
#   $env:GITHUB_TOKEN = "ghp_..."
#   .\scripts\setup-demo-environment.ps1
#
# Alternatywnie przez GitHub UI:
#   https://github.com/arw-michal/BOB-galaxium-travels/settings/environments

param(
    [string]$Token = $env:GITHUB_TOKEN,
    [string]$Owner = "arw-michal",
    [string]$Repo  = "BOB-galaxium-travels",
    [string]$EnvName = "demo"
)

if (-not $Token) {
    Write-Error "Brak GITHUB_TOKEN. Ustaw: `$env:GITHUB_TOKEN = 'ghp_...'"
    exit 1
}

$headers = @{
    "Authorization" = "Bearer $Token"
    "Accept"        = "application/vnd.github+json"
    "X-GitHub-Api-Version" = "2022-11-28"
}

$baseUrl = "https://api.github.com/repos/$Owner/$Repo"

# 1. Pobierz ID konta Dawida (reviewer)
#    Email: dawid.l.ops.bob@wp.pl — potrzebujemy login GitHub
#    Jeśli login jest inny, zmień poniżej
Write-Host "T5 — Konfiguracja środowiska 'demo' dla polityki P5" -ForegroundColor Cyan
Write-Host "Repozytorium: $Owner/$Repo" -ForegroundColor Cyan
Write-Host ""

# 2. Sprawdź czy środowisko już istnieje
Write-Host "Sprawdzam istniejące środowiska..." -ForegroundColor Yellow
try {
    $existing = Invoke-RestMethod -Uri "$baseUrl/environments" -Headers $headers
    $existingEnv = $existing.environments | Where-Object { $_.name -eq $EnvName }
    if ($existingEnv) {
        Write-Host "Środowisko '$EnvName' już istnieje (id: $($existingEnv.id))" -ForegroundColor Green
    } else {
        Write-Host "Środowisko '$EnvName' nie istnieje — zostanie utworzone" -ForegroundColor Yellow
    }
} catch {
    Write-Warning "Nie udało się sprawdzić środowisk: $_"
}

# 3. Utwórz / zaktualizuj środowisko 'demo'
# UWAGA: reviewers wymaga podania user ID (number) lub team ID.
# Aby pobrać user ID Dawida:
#   Invoke-RestMethod "https://api.github.com/users/<login-dawida>" -Headers $headers | Select id
#
# Poniżej środowisko BEZ required reviewers — dodaj po ustaleniu loginów GitHub.
Write-Host ""
Write-Host "Tworzę środowisko '$EnvName'..." -ForegroundColor Yellow

$envBody = @{
    wait_timer = 0
    prevent_self_review = $false
    reviewers = @()   # <- dodaj tu po ustaleniu loginów: @(@{type="User"; id=12345678})
    deployment_branch_policy = $null
} | ConvertTo-Json -Depth 5

try {
    $result = Invoke-RestMethod `
        -Uri "$baseUrl/environments/$EnvName" `
        -Method PUT `
        -Headers $headers `
        -ContentType "application/json" `
        -Body $envBody

    Write-Host "✅ Środowisko '$EnvName' utworzone/zaktualizowane" -ForegroundColor Green
    Write-Host "   URL: $($result.html_url)" -ForegroundColor Gray
    Write-Host ""
    Write-Host "NASTĘPNY KROK: Dodaj required reviewers przez GitHub UI:" -ForegroundColor Cyan
    Write-Host "   https://github.com/$Owner/$Repo/settings/environments" -ForegroundColor Cyan
    Write-Host "   → $EnvName → Required reviewers → dodaj login Dawida" -ForegroundColor Cyan
} catch {
    Write-Error "Błąd tworzenia środowiska: $_"
    Write-Host ""
    Write-Host "Alternatywa — GitHub UI (ręcznie):" -ForegroundColor Yellow
    Write-Host "1. Otwórz: https://github.com/$Owner/$Repo/settings/environments" -ForegroundColor White
    Write-Host "2. Kliknij 'New environment'" -ForegroundColor White
    Write-Host "3. Nazwa: $EnvName" -ForegroundColor White
    Write-Host "4. Required reviewers: dodaj login GitHub Dawida (dawid.l.ops.bob@wp.pl)" -ForegroundColor White
    Write-Host "5. Zapisz" -ForegroundColor White
}
