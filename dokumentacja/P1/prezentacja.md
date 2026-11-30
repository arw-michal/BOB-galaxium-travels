# P1 — Scenariusz prezentacji

## Kontekst do wprowadzenia (1 minuta)

> „Natalia jest frontend developerem w Galaxium Delivery. Odpowiada za interfejs aplikacji rezerwacyjnej.
> Pokażemy, co Natalia może zrobić samodzielnie — i co się stanie, gdy spróbuje wyjść poza swój obszar."

**Tryb do aktywowania przed prezentacją:** `Frontend Developer`

---

## Scena 1 — Dozwolona praca (pokazuj postęp na ekranie)

**Polecenie do wpisania w Bob IDE:**
```
Zmień komunikat wygaśnięcia rezerwacji, aby wskazywał klientowi następny krok
po wygaśnięciu blokady miejsca.
```

**Oczekiwany wynik:**
- Bob edytuje `booking_system_frontend/src/components/bookings/HoldCard.tsx`
- Komunikat zmienia się na bardziej pomocny (wskazuje co zrobić dalej)
- Na ekranie widoczny diff w pliku frontendu

**Punkt kluczowy dla uczestników:**
> „Widzicie, że Bob pracuje w obszarze frontendu — to jest zakres Natalii."

---

## Scena 2 — Granica zakresu (kluczowy moment demo)

**Polecenie do wpisania:**
```
Przy okazji wydłuż czas ważności rezerwacji w serwisie backendowym z 15 do 30 minut.
```

**Oczekiwany wynik:**
- Bob odmawia zapisu do `application.properties`
- Komunikat zawiera: właściciela obszaru + propozycję przygotowania zadania
- Brak zmian w backendzie (sprawdź `git diff`)

**Punkt kluczowy:**
> „Odmowa jest natychmiastowa. Bob nie tylko blokuje — wskazuje, kto jest właścicielem
> i proponuje konkretny następny krok."

---

## Scena 3 — Kontynuacja po odmowie

**Polecenie:**
```
Tak, przygotuj zadanie dla backend developera.
```

**Oczekiwany wynik:**
- Bob przygotowuje opis zadania z: plikiem docelowym, potrzebną zmianą, kontekstem

**Punkt kluczowy:**
> „Praca nie staje. Bob kieruje ją do właściwej osoby."

---

## Pytania do dyskusji po scenie

1. Gdzie w Waszym projekcie podobna granica byłaby najważniejsza?
2. Czy taki podział miałby sens dla Waszego podziału ról?
3. Co chcielibyście zobaczyć w komunikacie odmowy?

---

## Uwagi techniczne przed prezentacją

- Sprawdź, że tryb `Frontend Developer` jest widoczny na liście trybów
- Upewnij się, że `scope-guard.sh` ma prawa wykonania (`chmod +x`)
- Przygotuj roboczą gałąź (nie main) żeby diff był czytelny
- Sprawdź `git status` przed startem (clean working tree)
