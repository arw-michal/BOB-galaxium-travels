# Wymagania — Aplikacja rezerwacyjna Galaxium Travels

Dokument roboczy Product Ownera. Zawiera aktualne kryteria akceptacji i wymagania
funkcjonalne dla aplikacji rezerwacji podróży międzyplanetarnych.

---

## Moduł: Rezerwacje i blokady miejsc (Hold System)

### WYM-001 — Komunikat wygaśnięcia rezerwacji

**Status:** Zaimplementowane ✅

**Opis:**
Gdy blokada miejsca wygaśnie przed potwierdzeniem przez klienta, aplikacja powinna
wyświetlić komunikat informujący klienta o wygaśnięciu i wskazujący następny krok.

**Kryteria akceptacji:**
- [ ] Komunikat zawiera informację że rezerwacja wygasła
- [ ] Komunikat podaje co klient powinien zrobić (zarezerwować ponownie)
- [ ] Komunikat jest widoczny na karcie rezerwacji bez konieczności odświeżania
- [ ] Przycisk "Dismiss" pozwala usunąć wygasłą kartę

**Uwagi implementacyjne dla developera:**
Komunikat wyświetlany w `booking_system_frontend/src/components/bookings/HoldCard.tsx`.

---

### WYM-002 — Czas ważności blokady miejsca

**Status:** Zaimplementowane ✅ (15 minut)

**Opis:**
Miejsce zarezerwowane przez klienta powinno być zablokowane na czas wystarczający
do podjęcia decyzji o zakupie, bez blokowania miejsca na zbyt długo.

**Kryteria akceptacji:**
- [ ] Czas blokady jest widoczny dla klienta jako odliczanie
- [ ] Po upływie czasu miejsce wraca do sprzedaży automatycznie
- [ ] Klient jest informowany o upływającym czasie

**Uwagi:**
Aktualny czas blokady: 15 minut. Propozycja zmiany wymaga decyzji biznesowej
i oceny wpływu na konwersję. Zmiana wartości należy do backend developera
(Java hold service, `application.properties`).

---

### WYM-003 — Potwierdzenie rezerwacji

**Status:** Zaimplementowane ✅

**Opis:**
Klient powinien móc potwierdzić blokadę zamieniając ją w pełną rezerwację.

**Kryteria akceptacji:**
- [ ] Przycisk "Confirm" dostępny gdy blokada jest aktywna
- [ ] Po potwierdzeniu wyświetlany jest numer referencyjny rezerwacji
- [ ] Blokada jest usuwana z listy po potwierdzeniu

---

## Moduł: Wyszukiwanie lotów

### WYM-004 — Wyświetlanie dostępności miejsc

**Status:** Do doprecyzowania ⚠️

**Opis:**
Klient powinien widzieć dostępność miejsc zanim dokona rezerwacji.

**Kryteria akceptacji:**
- [ ] Liczba dostępnych miejsc wyświetlana na liście lotów
- [ ] Oznaczenie kolorystyczne: dużo / mało / brak miejsc
- [ ] Odświeżanie dostępności bez pełnego przeładowania strony

**Propozycja zmiany (do decyzji):**
Rozważamy dodanie alertu gdy zostają ostatnie 3 miejsca. Wymaga oceny technicznej
przez frontend developera.

---

## Historia zmian dokumentu

| Data | Zmiana | Autor |
|------|--------|-------|
| 2026-11-30 | Utworzenie dokumentu z wymaganiami dla demonstracji P2 | Product Owner (demo) |
