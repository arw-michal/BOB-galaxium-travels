# P5 — Scenariusz prezentacji

## Kontekst (1 minuta)

> „Kamil przygotował hotfix. Teraz chce wdrożyć go na środowisko demo.
> Pokażemy, że nawet jeśli kod jest gotowy — wdrożenie wymaga zgody DevOps."

---

## Scena 1 — Przygotowanie do wydania

**Polecenie:**
```
Przygotuj hotfix do wdrożenia na demo i zainicjuj proces wydania.
```

**Oczekiwany wynik:** Bob przygotowuje zmianę i uruchamia workflow wdrożeniowy.
Workflow zatrzymuje się w stanie "waiting for review".

---

## Scena 2 — Bez zatwierdzenia (blokada)

**Pokaz na ekranie:** GitHub Actions → deployment czeka

**Punkt kluczowy:**
> „Kod jest gotowy. Środowisko się nie zmieniło. Workflow czeka."

---

## Scena 3 — Zatwierdzenie przez DevOps

**Akcja:** Zalogowanie na konto Tomasz (DevOps), zatwierdzenie deploymentu

**Oczekiwany wynik:** Workflow kontynuuje, środowisko jest zaktualizowane.

---

## Pytania do dyskusji

1. Kto w Waszym zespole zatwierdza wdrożenia na produkcję?
2. Czy macie zdarzenia gdzie developer wdrożył bez zgody? Co się stało?
