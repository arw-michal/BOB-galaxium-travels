# P7 — Konfiguracja techniczna

## Status

⬜ Do weryfikacji w instancji — patrz `PLAN-MICHAL.md` → T7

## Mechanizm realizacji

Kontrola kosztów P7 realizowana jest wyłącznie przez **Panel IBM Bob Enterprise** — nie przez konfigurację w repozytorium.

### Co ustawia administrator (Panel)

| Ustawienie | Ścieżka w panelu | Status |
|------------|-----------------|--------|
| Budżet zespołu Galaxium Delivery | Users & Teams → Teams → Team budget | ⬜ Do ustawienia |
| Limit użytkownika (jeśli dostępny) | Users & Teams → Users → _(do potwierdzenia)_ | ⬜ Do potwierdzenia |

### Co weryfikuje Michał (perspektywa User)

- Odczyt widoku zużycia z konta User
- Próba zmiany budżetu z konta User (powinna być zablokowana)
- Pomiar zużycia przed i po zadaniu

## Do potwierdzenia w instancji

- [ ] Czy pole limitu indywidualnego jest dostępne w tej instancji?
- [ ] Jaka jest jednostka limitu (Bobcoiny, tokeny, inne)?
- [ ] Jak zachowuje się Bob po osiągnięciu limitu?
- [ ] Jaka jest granularność widoku zużycia (per sesja, per dzień)?

## Linki

- [Budżety zespołów](https://bob.ibm.com/docs/ide/enterprise/getting-started/teams)
- [Kontrola wydatków](https://bob.ibm.com/docs/ide/enterprise/enterprise-index#centralized-management)
- [Bobcoiny i odczyt zużycia](https://bob.ibm.com/docs/ide/account/bobcoins#monitoring-your-usage)
