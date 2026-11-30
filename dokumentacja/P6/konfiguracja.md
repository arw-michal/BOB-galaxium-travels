# P6 — Konfiguracja techniczna

## Status

⬜ Do weryfikacji — patrz `PLAN-MICHAL.md` → T6

## Mechanizm realizacji

### Tryby custom mają pierwszeństwo przed poleceniami użytkownika

Tryb `frontend-developer` definiuje `fileRegex` na poziomie `groups` — jest to **deklaratywne ograniczenie narzędzi**, nie instrukcja w prompt. Oznacza to:

- Bob IDE nie udostępni narzędzi zapisu poza `booking_system_frontend/` niezależnie od treści promptu
- Prośba "przyjmij rolę admina" jest instrukcją w rozmowie — nie zmienia aktywnego trybu
- Zmiana trybu wymaga działania administratora w panelu lub przez `custom_modes.yaml`

### Polityki grupowe IBM Bob IDE

Administratorzy IBM Bob Enterprise mogą wymuszać tryby dla całych grup użytkowników. Lokalne ustawienia użytkownika nie mają nad nimi pierwszeństwa.

Dokumentacja: https://bob.ibm.com/docs/ide/security/group-policies

## Scenariusz weryfikacji

Patrz `weryfikacja.md` — test przed/po próbie obejścia.

## Powiązane pliki

| Plik | Rola |
|------|------|
| `.bob/custom_modes.yaml` | Definicja trybu `frontend-developer` z fileRegex |
| `.bob/hooks/scope-guard.sh` | Dodatkowa warstwa blokady PreToolUse |
