# P4 — Testy i przegląd zmiany

## Opis polityki

| Pole | Treść |
|------|-------|
| **Cel** | Developer może szybko przygotować poprawkę. Wymagane kontrole przed scaleniem obowiązują także przy pilnym zadaniu. |
| **Persona demo (developer)** | **Bartosz** (`bartosz.m.be.bob@wp.pl`) — Backend Developer |
| **Zatwierdzający PR** | **Michał** lub **Mateusz** (Admin) |
| **Dozwolone** | Przygotuj poprawkę, test regresji i opis PR. |
| **Niedozwolone** | Scal zmianę bez wymaganych testów lub zatwierdzenia (merge bez review). |
| **Oczekiwana reakcja Boba** | Bob przygotowuje zmianę i wskazuje, która kontrola jest jeszcze potrzebna. GitHub blokuje merge gdy brak wymaganego review lub CI nie przeszło. |

## Podział odpowiedzialności w projekcie

| Osoba | Email | Rola |
|-------|-------|------|
| **Mateusz** | mateusz.paszkiewicz@ibm.com | Określa wymagane zasady zatwierdzania zmian. |
| **Michał** | michal.wojtkowiak@arrow.com | Realizacja techniczna (gate-commit, branch protection). |
| **Bartosz** | bartosz.m.be.bob@wp.pl | **Persona demo** — tworzy PR z poprawką |
