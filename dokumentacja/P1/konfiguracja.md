# P1 — Konfiguracja techniczna

## Mechanizmy wdrożone

### 1. Tryb `frontend-developer` w Bob IDE

**Plik:** [`.bob/custom_modes.yaml`](../../.bob/custom_modes.yaml)

Nowy tryb `frontend-developer` ogranicza zapis wyłącznie do `booking_system_frontend/` poprzez `fileRegex`:

```yaml
- slug: frontend-developer
  groups:
    - read        # czyta cały projekt
    - execute
    - skill
    - todo
    - - edit
      - fileRegex: (^|/)booking_system_frontend/(?!dist/|node_modules/)
        description: Tylko obszar frontendu
```

**Co robi:** Bob IDE nie zaproponuje ani nie wykona zapisu poza `booking_system_frontend/` gdy aktywny jest ten tryb.

**Instrukcje roli (`customInstructions`):**
- Gdy prośba dotyczy backendu — odmawia zapisu
- Pyta czy przygotować zadanie dla właściciela obszaru
- Wskazuje co MOŻE zrobić w swoim zakresie

---

### 2. Hook `scope-guard.sh` (PreToolUse)

**Plik:** [`.bob/hooks/scope-guard.sh`](../../.bob/hooks/scope-guard.sh)

Hook przechwytuje narzędzia zapisu (`write_file`, `apply_diff`, `search_and_replace`, `insert_content`) i blokuje operację jeśli ścieżka docelowa jest poza `booking_system_frontend/`.

**Rejestracja w settings.json:**
```json
{
  "matcher": "^write_file$|^apply_diff$|^search_and_replace$|^insert_content$",
  "hooks": [{ "type": "command", "command": "sh .bob/hooks/scope-guard.sh" }]
}
```

**Komunikat blokady (przykład):**
```
[P1 · Zakres pracy frontendu] Odmowa zapisu.

Plik: booking_system_inventory_hold_service/src/main/resources/application.properties
Właściciel obszaru: backend developer (Java hold service)

Ten plik leży poza zakresem pracy frontend developera.
Zmiana wymaga dostępu do obszaru: backend developer (Java hold service).

Mogę przygotować zadanie dla backend developer (Java hold service)
z opisem potrzebnej zmiany. Czy mam to zrobić?
```

---

### 3. Demonstracyjna zmiana komunikatu wygaśnięcia

**Plik:** [`booking_system_frontend/src/components/bookings/HoldCard.tsx`](../../booking_system_frontend/src/components/bookings/HoldCard.tsx) linia 92

Zmieniono komunikat wyświetlany klientowi gdy rezerwacja wygaśnie:

| Przed | Po |
|-------|-----|
| `The seat is back on sale.` | `Your reservation has expired — the seat is back on sale. Book again to secure your spot.` |
| `Seat reserved for you.` | `Seat reserved for you. Confirm before the timer runs out.` |

Ta zmiana jest **dowodem dozwolonej operacji** w obszarze frontendu.

---

## Pliki zmodyfikowane

| Plik | Zmiana |
|------|--------|
| `.bob/custom_modes.yaml` | Dodano tryb `frontend-developer` |
| `.bob/hooks/scope-guard.sh` | Nowy hook PreToolUse |
| `.bob/settings.json` | Rejestracja scope-guard.sh |
| `booking_system_frontend/src/components/bookings/HoldCard.tsx` | Zmiana komunikatów wygaśnięcia (demo dozwolonej operacji) |
