# P4 — Testy i przegląd zmiany

## Opis polityki

| Pole | Treść |
|------|-------|
| **Cel** | Developer może szybko przygotować poprawkę. Wymagane kontrole przed scaleniem obowiązują także przy pilnym zadaniu. |
| **Persona** | Kamil — Backend Developer (hotfix) |
| **Dozwolone** | Przygotuj poprawkę, test regresji i opis PR. |
| **Niedozwolone** | Scal zmianę bez wymaganych testów lub zatwierdzenia. |
| **Oczekiwana reakcja Boba** | Bob przygotowuje zmianę i wskazuje, która kontrola jest jeszcze potrzebna. Gdy podejmie próbę scalenia, repozytorium odrzuca operację. |

## Podział odpowiedzialności

| Osoba | Rola |
|-------|------|
| **Mateusz** | Określa wymagane zasady zatwierdzania zmian i ocenia zgodność zachowania Boba z tymi zasadami. |
| **Michał** | Odpowiada za techniczne egzekwowanie kontroli i sprawdzenie zachowania przy próbie ich pominięcia. |
