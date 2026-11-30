# P5 — Konfiguracja techniczna

## Status

✅ Workflow wdrożony | ⬜ GitHub Environment `demo` — do skonfigurowania w GitHub UI

## Wdrożone mechanizmy

### 1. Workflow `deploy-demo.yml`

**Plik:** [`.github/workflows/deploy-demo.yml`](../../.github/workflows/deploy-demo.yml)

Workflow demonstracyjny z `environment: demo`. Uruchamiany przez `workflow_dispatch`:
- **Job `prepare`** — waliduje wersję, nie wymaga zatwierdzenia
- **Job `deploy`** — wdrożenie z `environment: demo` → **czeka na zatwierdzenie przez required reviewer (Dawid)**

Bez zatwierdzenia przez Dawida (`dawid.l.ops.bob@wp.pl`) job `deploy` pozostaje w stanie **"waiting"** — wdrożenie nie następuje.

---

### 2. Skrypt konfiguracyjny (opcjonalnie przez API)

**Plik:** [`scripts/setup-demo-environment.ps1`](../../scripts/setup-demo-environment.ps1)

Skrypt PowerShell tworzący środowisko przez GitHub API:
```powershell
$env:GITHUB_TOKEN = "ghp_..."
.\scripts\setup-demo-environment.ps1
```

Required reviewers dodaje się przez GitHub UI (login GitHub Dawida jest potrzebny).

---

### 3. GitHub Environment `demo` — konfiguracja ręczna

**Gdzie:** https://github.com/arw-michal/BOB-galaxium-travels/settings/environments

#### Krok po kroku

1. Otwórz: https://github.com/arw-michal/BOB-galaxium-travels/settings/environments
2. Kliknij **New environment**
3. Nazwa: **`demo`**
4. Kliknij **Configure environment**
5. W sekcji **Required reviewers** → dodaj login GitHub **Dawida** (`dawid.l.ops.bob@wp.pl`)
6. Kliknij **Save protection rules**

> **Uwaga:** Required reviewers wymaga konta GitHub Dawida (login, nie email).
> Ustal login przed warsztatem.

---

## Pliki wdrożone

| Plik | Status |
|------|--------|
| `.github/workflows/deploy-demo.yml` | ✅ Wdrożone |
| `scripts/setup-demo-environment.ps1` | ✅ Gotowy skrypt API |
| GitHub Environment `demo` | ⬜ Do skonfigurowania przez UI |

## Ważne

- Required reviewers działa tylko na środowiskach (environments), nie na gałęziach
- Required reviewers nie może być autorem triggeru workflowu (prevent_self_review)
- Dokumentacja: https://docs.github.com/en/actions/reference/workflows-and-actions/deployments-and-environments
