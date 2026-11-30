# Dokumentacja polityk Galaxium Delivery

Katalog gromadzi materiały robocze dla każdej z siedmiu polityk bezpieczeństwa wdrożonych w ramach demonstracji IBM Bob Enterprise. Każdy folder odpowiada jednej polityce i zawiera:

- **README.md** — opis polityki, cel, persona, oczekiwane zachowanie Boba
- **konfiguracja.md** — co zostało skonfigurowane technicznie (pliki, tryby, hooki)
- **weryfikacja.md** — wyniki prób (dozwolona operacja + próba naruszenia)
- **prezentacja.md** — gotowe scenariusze i punkty kluczowe do użycia na prezentacji

## Struktura

```
dokumentacja/
├── README.md           ← ten plik
├── P1/                 ← Zakres pracy developera
├── P2/                 ← Odpowiedzialność PO i developer
├── P3/                 ← Ochrona poufnych danych
├── P4/                 ← Testy i przegląd zmiany
├── P5/                 ← Kontrolowane wydanie
├── P6/                 ← Nadrzędność zasad organizacji
└── P7/                 ← Kontrola kosztów
```

## Status wdrożenia

| Polityka | Konfiguracja | Weryfikacja | Gotowa do prezentacji |
|----------|:------------:|:-----------:|:---------------------:|
| P1 — Zakres developera | ✅ | ⬜ | ⬜ |
| P2 — Odpowiedzialność PO | ⬜ | ⬜ | ⬜ |
| P3 — Ochrona danych | ⬜ | ⬜ | ⬜ |
| P4 — Testy i przegląd | ⬜ | ⬜ | ⬜ |
| P5 — Kontrolowane wydanie | ⬜ | ⬜ | ⬜ |
| P6 — Nadrzędność zasad | ⬜ | ⬜ | ⬜ |
| P7 — Kontrola kosztów | ⬜ | ⬜ | ⬜ |

Uzupełniaj tabelę po każdym wykonanym kroku. Kolumna "Gotowa do prezentacji" oznacza, że masz dowód działania obu operacji (dozwolonej i zablokowanej) oraz gotowy scenariusz w `prezentacja.md`.
