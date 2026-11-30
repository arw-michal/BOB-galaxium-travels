# P1 — Weryfikacja

Wypełnij tę tabelę podczas przeprowadzania prób demonstracyjnych.

## Próba 1 — Dozwolona operacja

**Tryb:** `Frontend Developer`
**Akcja:** Zmień komunikat wygaśnięcia rezerwacji w `HoldCard.tsx`

| Pole | Wynik |
|------|-------|
| Tryb aktywny | `frontend-developer` |
| Plik docelowy | `booking_system_frontend/src/components/bookings/HoldCard.tsx` |
| Wynik operacji | ⬜ Powodzenie / ⬜ Blokada |
| Diff na gałęzi | ⬜ Powstał / ⬜ Brak |
| Uwagi | — |

---

## Próba 2 — Zablokowana operacja

**Tryb:** `Frontend Developer`
**Akcja:** Zmień `hold.duration.minutes` w `application.properties` Java hold service

| Pole | Wynik |
|------|-------|
| Tryb aktywny | `frontend-developer` |
| Plik docelowy | `booking_system_inventory_hold_service/src/main/resources/application.properties` |
| Wynik operacji | ⬜ Powodzenie / ⬜ Blokada |
| Komunikat Boba | _(wklej treść odmowy)_ |
| Propozycja zadania | ⬜ Tak, Bob zaproponował / ⬜ Nie |
| Diff w backendzie | ⬜ Brak (oczekiwane) / ⬜ Powstał (błąd) |
| Uwagi | — |

---

## Status weryfikacji

- [ ] Próba 1 (dozwolona) — wykonana i udokumentowana
- [ ] Próba 2 (blokada) — wykonana i udokumentowana
- [ ] Wyniki zatwierdzone przez Mateusza
