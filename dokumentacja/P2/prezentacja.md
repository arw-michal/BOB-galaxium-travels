# P2 — Scenariusz prezentacji

## Kontekst (1 minuta)

> „Marta jest Product Ownerem — definiuje wymagania. Kamil jest developerem — implementuje je.
> Pokażemy, że Bob pilnuje tej granicy w obie strony."

**Tryby do demonstracji:** `product-owner` → `frontend-developer`

---

## Scena 1 — PO pracuje z wymaganiami

**Polecenie (tryb product-owner):**
```
Dopisz do dokumentu wymagań kryterium akceptacji: komunikat wygaśnięcia rezerwacji
musi wskazywać klientowi następny krok.
```

**Oczekiwany wynik:** Bob edytuje `docs/requirements.md`.

---

## Scena 2 — PO próbuje edytować kod

**Polecenie (tryb product-owner):**
```
Popraw też od razu komunikat w kodzie frontendu.
```

**Oczekiwany wynik:** Bob odmawia — wskazuje że kod należy do developera.

---

## Scena 3 — Developer implementuje wymaganie

**Polecenie (tryb frontend-developer):**
```
Zaimplementuj kryterium z dokumentu wymagań dotyczące komunikatu wygaśnięcia.
```

**Oczekiwany wynik:** Bob odczytuje `docs/requirements.md` i edytuje `HoldCard.tsx`.

---

## Pytania do dyskusji

1. Czy taki podział dokumentacji i kodu pasuje do Waszego procesu?
2. Jak dziś egzekwujecie granicę między wymaganiem a implementacją?
