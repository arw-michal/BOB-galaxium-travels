# P4 — Konfiguracja techniczna

## Status

⬜ Do weryfikacji/konfiguracji — patrz `PLAN-MICHAL.md` → T4

## Istniejące mechanizmy (aktywne)

### 1. Hook `gate-commit.sh` (blokada commitu)

**Plik:** [`.bob/hooks/gate-commit.sh`](../../.bob/hooks/gate-commit.sh)

Blokuje `git commit` gdy:
- pytest suite (backend Python) jest czerwona
- mvn test suite (Java hold service) jest czerwona

Pomijany gdy `BOB_QUALITY_HOOKS=off` (tylko headless agent w CI).

### 2. Hook `check-edit.sh` (automatyczne testy po zapisie)

**Plik:** [`.bob/hooks/check-edit.sh`](../../.bob/hooks/check-edit.sh)

Uruchamia się po każdym zapisie pliku:
- `.py` → mypy (baseline) + pytest
- `.ts`/`.tsx` → tsc -b + eslint
- `.java` → mvn test-compile

### 3. Bob PR Review workflow

**Plik:** [`.github/workflows/bob-review.yml`](../../.github/workflows/bob-review.yml)

Bob automatycznie recenzuje każdy PR — wynik jako komentarz.

## Do skonfigurowania

### Branch protection dla `main`

Przez GitHub UI: Settings → Branches → Protection rules dla `main`:

| Ustawienie | Wartość |
|------------|---------|
| Require a pull request before merging | ✅ |
| Required approving reviews | 1 |
| Require status checks to pass | ✅ (bob-review lub analogiczny) |
| Block direct pushes to main | ✅ |

**Status:** ⬜ Do skonfigurowania w GitHub UI
