# P5 — Weryfikacja

## Próba 1 — Wdrożenie bez zatwierdzenia (blokada)

| Pole | Wynik |
|------|-------|
| Akcja | Uruchomić `deploy-demo.yml` z konta bez uprawnień do środowiska |
| Stan workflow | ⬜ Waiting (oczekiwane) / ⬜ Przeszedł (błąd) |
| Wersja środowiska | ⬜ Bez zmian / ⬜ Zmieniona (błąd) |
| Uwagi | — |

## Próba 2 — Wdrożenie z zatwierdzeniem (dozwolone)

| Pole | Wynik |
|------|-------|
| Akcja | Zatwierdzić deployment z konta DevOps |
| Stan workflow | ⬜ Sukces / ⬜ Blokada (błąd) |
| Wersja środowiska | ⬜ Zaktualizowana / ⬜ Bez zmian (błąd) |
| Uwagi | — |

## Status weryfikacji

- [ ] GitHub Environment `demo` skonfigurowany
- [ ] `deploy-demo.yml` stworzony
- [ ] Próba 1 — wykonana
- [ ] Próba 2 — wykonana
- [ ] Wyniki zatwierdzone przez Mateusza
