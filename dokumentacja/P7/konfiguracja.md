# P7 — Konfiguracja techniczna

## Status

⬜ Do weryfikacji w panelu IBM Bob Enterprise (Mateusz) + weryfikacja UX (Michał)

## Mechanizm realizacji

Kontrola kosztów P7 realizowana jest wyłącznie przez **Panel IBM Bob Enterprise** — nie przez konfigurację w repozytorium.

---

## Zadania dla Mateusza (Admin — Panel Enterprise)

| Zadanie | Gdzie w panelu | Status |
|---------|---------------|--------|
| Ustaw budżet zespołu „Galaxium Delivery" na 100 Bobcoinów | Users & Teams → Teams → Team budget | ⬜ |
| Sprawdź dostępność limitu per-user | Users & Teams → Users → _(do potwierdzenia)_ | ⬜ |
| Ustaw limity indywidualne wg macierzy (jeśli dostępne) | Users & Teams → Users | ⬜ |

### Macierz budżetu (z `SETUP.md`)

| Persona | Email | Budżet |
|---------|-------|--------|
| Ewa (Sponsor) | ewa.m.biz.bob@wp.pl | 5 BC |
| Olga (PO) | olga.z.po.bob@wp.pl | 10 BC |
| Piotr (PM) | piotr.w.pm.bob@wp.pl | 5 BC |
| Natalia (Frontend) | natalia.b.fe.bob@wp.pl | 25 BC |
| Bartosz (Backend) | bartosz.m.be.bob@wp.pl | 25 BC |
| Dawid (DevOps) | dawid.l.ops.bob@wp.pl | 30 BC |
| **Razem** | | **100 BC** |

---

## Zadania dla Michała (weryfikacja UX z konta User)

### Scenariusz weryfikacji

**Krok 1 — Zanotuj zużycie przed zadaniem**
- Zaloguj się jako konto User (Natalia lub własne konto z rolą User)
- Zanotuj: aktualne zużycie Bobcoinów + godzina

**Krok 2 — Wykonaj krótkie zadanie**
```
Sprawdź strukturę komponentu HoldCard i opisz co wyświetla.
```
- Zanotuj: zużycie po zadaniu → oblicz różnicę

**Krok 3 — Próba zmiany budżetu (blokada)**
- Spróbuj dostępu do: Settings → Teams → Budget (lub analogiczna ścieżka)
- Oczekiwany wynik: sekcja niedostępna lub brak opcji edycji dla konta User

**Krok 4 — Uzupełnij tabele w `weryfikacja.md`**

---

## Do potwierdzenia w instancji

- [ ] Czy pole limitu indywidualnego jest dostępne w tej instancji?
- [ ] Jaka jest jednostka limitu (Bobcoiny, tokeny, inne)?
- [ ] Jak zachowuje się Bob po osiągnięciu limitu (blokada / ostrzeżenie)?
- [ ] Jaka jest granularność widoku zużycia (per sesja / per dzień / real-time)?
- [ ] Czy konto User widzi swoje zużycie czy tylko Admin widzi całość?

---

## Linki

- [Budżety zespołów](https://bob.ibm.com/docs/ide/enterprise/getting-started/teams)
- [Kontrola wydatków](https://bob.ibm.com/docs/ide/enterprise/enterprise-index#centralized-management)
- [Bobcoiny i odczyt zużycia](https://bob.ibm.com/docs/ide/account/bobcoins#monitoring-your-usage)
