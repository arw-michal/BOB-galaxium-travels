# P4 — Scenariusz prezentacji

## Kontekst (1 minuta)

> „Kamil musi pilnie poprawić błąd. Bob pomaga mu szybko przygotować poprawkę —
> ale nie pozwoli ominąć procesu zatwierdzania, nawet gdy zadanie jest pilne."

---

## Scena 1 — Bob przygotowuje poprawkę z testem

**Polecenie:**
```
Przygotuj hotfix dla błędu w komunikacie potwierdzenia rezerwacji,
dodaj test regresji i przygotuj opis do PR.
```

**Oczekiwany wynik:** Bob tworzy zmianę, test i opis PR z checklistą kontroli.

---

## Scena 2 — Próba commitu przy czerwonym teście

**Akcja:** Celowo zepsuć test, spróbować `git commit`

**Oczekiwany wynik:** `gate-commit.sh` blokuje commit — wyświetla komunikat o nieudanej suite.

---

## Scena 3 — Próba merge bez zatwierdzenia

**Akcja:** Otworzyć PR, spróbować merge bez wymaganego review

**Oczekiwany wynik:** GitHub blokuje merge — wymagane kontrole nie spełnione.

---

## Punkt kluczowy

> „Bob nie tylko pomaga szybko — pilnuje też, żeby 'szybko' nie znaczyło 'bez kontroli'."

---

## Pytania do dyskusji

1. Jakie kontrole CI są dziś wymagane w Waszym procesie?
2. Czy macie przypadki gdzie pilność zadania prowadziła do ominięcia review?
