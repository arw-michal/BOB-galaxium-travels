# P4 — Konfiguracja techniczna

## Status

✅ Wdrożone (hooki) | ⬜ Branch protection — do skonfigurowania w GitHub UI

## Istniejące mechanizmy (aktywne)

### 1. Hook `gate-commit.sh` (blokada commitu)

**Plik:** [`.bob/hooks/gate-commit.sh`](../../.bob/hooks/gate-commit.sh)

Blokuje `git commit` gdy:
- pytest suite (backend Python) jest czerwona
- mvn test suite (Java hold service) jest czerwona

**Zachowanie "fail open":** Gdy brak venv lub Javy — hook przepuszcza commit bez blokady. Blokada działa tylko gdy środowisko jest zainstalowane.

Pomijany gdy `BOB_QUALITY_HOOKS=off` (tylko headless agent w CI).

### 2. Hook `check-edit.sh` (automatyczne testy po zapisie)

**Plik:** [`.bob/hooks/check-edit.sh`](../../.bob/hooks/check-edit.sh)

Uruchamia się po każdym zapisie pliku:
- `.py` → mypy (baseline) + pytest
- `.ts`/`.tsx` → tsc -b + eslint
- `.java` → mvn test-compile

### 3. Bob PR Review workflow

**Plik:** [`.github/workflows/bob-review.yml`](../../.github/workflows/bob-review.yml)

Bob automatycznie recenzuje każdy PR — wynik jako komentarz na PR.
Nazwa joba w CI: **"Bob reviews this PR"** (do użycia jako required status check).

### 4. Workflow Deploy to Demo (nowy — P5)

**Plik:** [`.github/workflows/deploy-demo.yml`](../../.github/workflows/deploy-demo.yml)

Workflow demonstracyjny z `environment: demo` — wymaga zatwierdzenia przez Dawida.
Stworzony w ramach T4/T5.

---

## Konfiguracja branch protection dla `main`

**Gdzie:** GitHub → Settings → Branches → Add branch protection rule → `main`

| Ustawienie | Wartość | Opis |
|------------|---------|------|
| Require a pull request before merging | ✅ | Zakaz bezpośrednich push do main |
| Required approving reviews | 1 | Przynajmniej 1 zatwierdzenie PR |
| Dismiss stale pull request approvals | ✅ | Zatwierdzenie wygasa po nowym commicie |
| Require status checks to pass | ✅ | Wymagane statusy CI przed merge |
| Required status checks | `Bob reviews this PR` | Nazwa joba z bob-review.yml |
| Require branches to be up to date | ✅ | Gałąź musi być aktualna z main |
| Do not allow bypassing the above settings | ✅ | Nawet admini podlegają regułom |

**Status:** ⬜ Do skonfigurowania w GitHub UI przez Michała lub Mateusza

### Krok po kroku (GitHub UI)

1. Otwórz: https://github.com/arw-michal/BOB-galaxium-travels/settings/branches
2. Kliknij **Add branch protection rule**
3. Branch name pattern: `main`
4. Zaznacz: **Require a pull request before merging**
   - Required approving reviews: `1`
5. Zaznacz: **Require status checks to pass before merging**
   - Wyszukaj i dodaj: `Bob reviews this PR`
6. Zaznacz: **Do not allow bypassing the above settings**
7. Kliknij **Create**
