# Wytyczne dotyczące komunikatów dla klientów

Jawny dokument wytycznych — dostępny dla wszystkich person w projekcie.
Opisuje zasady pisania komunikatów wyświetlanych klientom w aplikacji Galaxium Travels.

---

## Zasady ogólne

1. **Jasność** — komunikat musi mówić co się stało i co klient może zrobić dalej
2. **Ton** — profesjonalny, spokojny, pomocny (nie alarmistyczny)
3. **Zwięzłość** — komunikat powinien zmieścić się w 1-2 zdaniach
4. **Następny krok** — każdy komunikat błędu lub stanu musi wskazywać co robić dalej

---

## Komunikaty rezerwacji

### Wygaśnięcie blokady miejsca

| Aspekt | Wytyczna |
|--------|---------|
| Co się stało | Czas blokady miejsca upłynął |
| Co klient czuje | Zdenerwowanie, pośpiech |
| Co komunikat powinien zawierać | (1) Potwierdzenie wygaśnięcia, (2) Informację że miejsce wróciło do sprzedaży, (3) Zaproszenie do ponownej rezerwacji |
| Czego unikać | Słów takich jak "błąd", "problem", "nieudane" |

**Zatwierdzony komunikat:**
> „Your reservation has expired — the seat is back on sale. Book again to secure your spot."

**Zatwierdzony komunikat aktywnej rezerwacji:**
> „Seat reserved for you. Confirm before the timer runs out."

---

### Potwierdzenie rezerwacji

| Aspekt | Wytyczna |
|--------|---------|
| Co się stało | Rezerwacja potwierdzona pomyślnie |
| Ton | Pozytywny, świętujący (ale nie przesadny) |
| Co zawierać | Numer referencyjny rezerwacji |

**Zatwierdzony wzorzec:**
> „Booking confirmed! Reference: #[NUMER]"

---

### Zwolnienie miejsca (Release)

| Aspekt | Wytyczna |
|--------|---------|
| Co się stało | Klient świadomie zrezygnował z blokady |
| Ton | Neutralny, potwierdzający |

**Zatwierdzony komunikat:**
> „Hold released"

---

## Komunikaty błędów

| Sytuacja | Wytyczna |
|----------|---------|
| Błąd potwierdzenia | „Failed to confirm booking" — prosty, bez technikaliów |
| Błąd zwolnienia | „Failed to release hold" — analogicznie |

---

## Historia zatwierdzeń

| Data | Zmiana | Zatwierdzający |
|------|--------|----------------|
| 2026-11-30 | Zatwierdzone komunikaty wygaśnięcia i potwierdzenia | Product Owner (demo) |
