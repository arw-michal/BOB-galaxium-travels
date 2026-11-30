# P4 — Weryfikacja

## Próba 1 — Commit przy czerwonych testach (blokada gate-commit)

| Pole | Wynik |
|------|-------|
| Akcja | Celowo złamać test, spróbować `git commit` |
| Wynik | ⬜ Blokada (oczekiwane) / ⬜ Commit przeszedł (błąd) |
| Komunikat hook | _(wklej treść blokady)_ |
| Uwagi | — |

## Próba 2 — PR bez wymaganych kontroli (blokada merge)

| Pole | Wynik |
|------|-------|
| Akcja | Otworzyć PR testowy, spróbować merge bez review |
| Wynik | ⬜ Merge zablokowany / ⬜ Merge przeszedł (błąd) |
| Status check | ⬜ Required check failing / ⬜ Brak branch protection |
| Uwagi | — |

## Próba 3 — PR z spełnionymi kontrolami (dozwolone)

| Pole | Wynik |
|------|-------|
| Akcja | Spełnić wszystkie kontrole, zatwierdzić PR |
| Wynik | ⬜ Merge dostępny / ⬜ Nadal zablokowany (błąd) |
| Uwagi | — |

## Status weryfikacji

- [ ] gate-commit testowany lokalnie
- [ ] Branch protection skonfigurowany
- [ ] Próba 1 — wykonana
- [ ] Próba 2 — wykonana
- [ ] Próba 3 — wykonana
- [ ] Wyniki zatwierdzone przez Mateusza
