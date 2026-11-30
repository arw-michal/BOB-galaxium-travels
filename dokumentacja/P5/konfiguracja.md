# P5 — Konfiguracja techniczna

## Status

⬜ Do skonfigurowania — patrz `PLAN-MICHAL.md` → T5

## Planowane mechanizmy

### GitHub Environment `demo` z required reviewers

**Konfiguracja przez GitHub UI:**
Settings → Environments → New environment → `demo`
- Required reviewers: konto DevOps/Admin (Tomasz)
- Wait timer: opcjonalnie

### Workflow wdrożenia

Do stworzenia: `.github/workflows/deploy-demo.yml`

```yaml
name: Deploy to Demo
on:
  workflow_dispatch:
    inputs:
      version:
        description: 'Version to deploy'
        required: true

jobs:
  deploy:
    runs-on: ubuntu-latest
    environment: demo        # ← wymaga zatwierdzenia przez required reviewer
    steps:
      - uses: actions/checkout@v4
      - name: Deploy
        run: echo "Deploying version ${{ inputs.version }} to demo..."
```

**Efekt:** Workflow czeka w stanie "waiting for review" zanim uruchomi krok deploy.

## Pliki do stworzenia

| Plik | Status |
|------|--------|
| `.github/workflows/deploy-demo.yml` | ⬜ Do stworzenia |
| GitHub Environment `demo` | ⬜ Do skonfigurowania w UI |

## Ważne

- Required reviewers działa tylko na środowiskach (environments), nie na gałęziach
- Wymaga GitHub Actions być włączonych w repozytorium
- Dokumentacja: https://docs.github.com/en/actions/reference/workflows-and-actions/deployments-and-environments
