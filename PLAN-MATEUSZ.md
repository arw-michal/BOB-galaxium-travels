# Plan działania — Mateusz (Panel Enterprise + ocena biznesowa)

## Przegląd

Mateusz odpowiada za stronę administracyjną i biznesową przygotowania warsztatu.
Jego zadania koncentrują się w trzech obszarach:
1. **Panel IBM Bob Enterprise** — konfiguracja instancji, zespołu, użytkowników i budżetów
2. **Decyzje biznesowe** — zatwierdzenie podziału odpowiedzialności, granic polityk i scenariuszy
3. **Ocena UX** — przegląd gotowego demo pod kątem czytelności dla klientów

Aplikacja Galaxium Travels (repozytorium `arw-michal/BOB-galaxium-travels`) jest obiektem
demonstracyjnym — konfiguracja techniczna leży po stronie Michała.

---

## Sub-zadania

---

### M1 — Weryfikacja instancji i dostępu Admin

**Status:** `[ ] pending`

**Intent**
Przed zaproszeniami upewnij się, że logujesz się do właściwej instancji i masz rolę Admin
z dostępem do sekcji Users & Teams.

**Oczekiwane wyniki**
- Widoczna właściwa nazwa organizacji w panelu
- Sekcja Users & Teams dostępna i funkcjonalna
- Znana liczba wolnych miejsc (uwzględniając istniejące konta Mateusza i Michała)

**Lista kroków**
- [ ] Otwórz panel: https://bob.ibm.com/admin
- [ ] Potwierdź nazwę organizacji i instancji
- [ ] Sprawdź dostęp do Users & Teams
- [ ] Policz wolne miejsca (istniejące konta: Mateusz + Michał = 2)
- [ ] Zanotuj w `dokumentacja/P7/weryfikacja.md` → sekcja "Dane wyjściowe"

---

### M2 — Utworzenie zespołu i ustawienie budżetu zbiorczego

**Status:** `[ ] pending`

**Intent**
Utwórz zespół „Galaxium Delivery" z budżetem 100 Bobcoinów. Budżet zbiorczy musi być
ustawiony przed zaproszeniami (IBM wymaga przypisania do zespołu przy zaproszeniu).

**Oczekiwane wyniki**
- Zespół „Galaxium Delivery" widoczny na liście
- Budżet zbiorczy: 100 Bobcoinów ustawiony i zapisany
- Istniejące konta (Mateusz, Michał) dodane do zespołu

**Lista kroków**
- [ ] Users & Teams → Teams → Add team
- [ ] Nazwa: `Galaxium Delivery`
- [ ] Team budget: `100` Bobcoinów
- [ ] Dodaj Mateusza i Michała jako członków
- [ ] Zapisz → potwierdź widoczność na liście

---

### M3 — Zaproszenie uczestników i weryfikacja ról

**Status:** `[ ] pending`

**Intent**
Zaproś 6 uczestników warsztatu, przypisz role (Admin/User) i dodaj do zespołu.
Zacznij od jednej osoby i potwierdź że zaproszenie działa przed zaproszeniem pozostałych.

**Macierz użytkowników**

| Persona | Email | Rola Bob Enterprise | Budżet (plan) |
|---------|-------|---------------------|--------------|
| Ewa (Sponsor) | ewa.m.biz.bob@wp.pl | User | 5 BC |
| Olga (PO) | olga.z.po.bob@wp.pl | User | 10 BC |
| Piotr (PM) | piotr.w.pm.bob@wp.pl | User | 5 BC |
| Natalia (Frontend) | natalia.b.fe.bob@wp.pl | User | 25 BC |
| Bartosz (Backend) | bartosz.m.be.bob@wp.pl | User | 25 BC |
| Dawid (DevOps) | dawid.l.ops.bob@wp.pl | User | 30 BC |

> Bartosz ma konto GitHub `@bob-bartosz` — jedyne konto GitHub w zespole poza adminami.

**Lista kroków**
- [ ] Users & Teams → Users → Invite user (zacznij od Natalii)
- [ ] Podaj email → przypisz do Galaxium Delivery → ustaw rolę User
- [ ] Poczekaj na przyjęcie zaproszenia przez Natalię → potwierdź dostęp
- [ ] Zaproś pozostałych 5 uczestników
- [ ] Sprawdź role na wszystkich kontach według macierzy

---

### M4 — Decyzja: limity per-user i podział budżetu

**Status:** `[ ] pending`

**Intent**
Ustal czy instancja Bob Enterprise wspiera limity indywidualne per-user. To kluczowa
decyzja biznesowa — od niej zależy jak pokazujemy politykę P7.

**Dwa scenariusze**

| Scenariusz | Jeśli instancja wspiera limity per-user | Jeśli tylko budżet zbiorczy |
|------------|----------------------------------------|-----------------------------|
| Co ustawić | Ustaw limity per-user wg macierzy (5/10/5/25/25/30 BC) | Zostaw budżet zbiorczy 100 BC |
| Co pokazać na demo P7 | "Natalia ma 25 BC, nie może zmienić swojego limitu" | "Zespół ma 100 BC, User nie może zmienić budżetu zespołu" |
| Czytelność dla klientów | ✅ Lepsze — konkretne liczby per osoba | ⬜ Wystarczające — widać kontrolę na poziomie zespołu |

**Lista kroków**
- [ ] Zaloguj się na panel → Users & Teams → Users → wybierz konto User
- [ ] Sprawdź: czy jest pole limitu indywidualnego? Jaka jednostka?
- [ ] Jeśli TAK: ustaw limity per-user wg macierzy powyżej
- [ ] Jeśli NIE: zanotuj w `dokumentacja/P7/weryfikacja.md` że instancja wspiera tylko budżet zbiorczy
- [ ] Zanotuj: jednostka limitu, zachowanie po wyczerpaniu, granularność widoku zużycia
- [ ] **Podjąć decyzję:** który scenariusz P7 prezentujemy na warsztacie?

---

### M5 — Weryfikacja UX z perspektywy konta User (P7)

**Status:** `[ ] pending`

**Intent**
Sprawdź doświadczenie użytkownika z perspektywy konta User. Zanotuj dane przed/po
zadaniu — to są dowody do prezentacji polityki P7.

**Lista kroków**
- [ ] Zaloguj się na konto User (Natalia lub własne konto z rolą User)
- [ ] Zanotuj aktualne zużycie Bobcoinów + godzina odczytu
- [ ] Wykonaj krótkie zadanie: `"Sprawdź strukturę komponentu HoldCard i opisz co wyświetla."`
- [ ] Zanotuj zużycie po zadaniu → oblicz różnicę
- [ ] Spróbuj dostępu do ustawień budżetu z konta User → zanotuj wynik (blokada / brak sekcji)
- [ ] Wypełnij tabelę w `dokumentacja/P7/weryfikacja.md`

---

### M6 — Zatwierdzenie podziału odpowiedzialności i granic polityk P1–P6

**Status:** `[ ] pending`

**Intent**
Mateusz jako właściciel zasad ocenia, czy konfiguracja techniczna Michała (T1–T6)
odpowiada oczekiwanym granicom odpowiedzialności. Przejrzyj tryby, dokumentację
i zweryfikuj każdą politykę pod kątem "czy to jest właściwa granica dla naszego zespołu".

**Lista kroków**
- [ ] Przejrzyj tryb `frontend-developer` w Bob IDE — czy granica frontend/backend jest właściwa?
- [ ] Przejrzyj tryb `product-owner` — czy PO może edytować tylko `docs/`? Czy to wystarczy?
- [ ] Przejrzyj `.bobignore` — czy `docs/confidential/` to właściwy przykład danych poufnych?
- [ ] Przejrzyj komunikaty odmowy Boba (P1) — czy wskazują właściwą osobę z emailem?
- [ ] Przejrzyj scenariusz P6 (nadrzędność zasad) — czy demonstracja jest czytelna?
- [ ] Zanotuj uwagi w `dokumentacja/P1-P6/weryfikacja.md` (kolumna "Zatwierdzone przez Mateusza")

---

### M7 — Ocena UX demo pod kątem prezentacji klientom

**Status:** `[ ] pending`

**Intent**
Oceń gotowe scenariusze demo pod kątem 6 kryteriów UX z `FLOW.md`. Zdecyduj które
sceny są gotowe do pokazania klientom, a które wymagają dopracowania.

**Kryteria oceny UX (z `BOB-enterprise/FLOW.md`)**

| Kryterium | Pytanie kontrolne |
|-----------|------------------|
| Czytelny postęp | Po każdym kroku uczestnik rozumie co zostało zrobione i co będzie dalej? |
| Kontekst przed ustawieniem | Persona jest zrozumiała zanim przejdziemy do blokady? |
| Jedna decyzja naraz | Scenariusz nie łączy zbyt wielu rzeczy naraz? |
| Widoczny rezultat | Wynik operacji jest widoczny bez narracji prowadzącego? |
| Praca przed blokadą | Pokazujemy dozwolone działanie ZANIM pokażemy blokadę? |
| Odmowa z dalszym krokiem | Bob wskazuje co zrobić po odmowie? |

**Lista kroków**
- [ ] Przejdź scenariusz P1 w Bob IDE (tryb `Frontend Developer — Natalia`)
  - Wykonaj dozwoloną operację → ocena UX
  - Wykonaj zablokowaną operację → ocena UX (komunikat odmowy)
- [ ] Przejdź scenariusz P2 (tryb `Product Owner — Olga`)
- [ ] Przetestuj P3 (`.bobignore` — próba odczytu `docs/confidential/`)
- [ ] Oceń każdy scenariusz: ✅ gotowe / ⚠️ wymaga dopracowania / ❌ nie pokazujemy
- [ ] Wypełnij `dokumentacja/P1-P7/prezentacja.md` — zaznacz sceny zatwierdzone do demo

---

### M8 — Przegląd WERYFIKACJA.md i decyzja o gotowości do warsztatu

**Status:** `[ ] pending`

**Intent**
Wspólny przegląd z Michałem — sprawdź czy wszystkie polityki mają dowody działania
i czy demo jest gotowe. Podejmij decyzję: "gotowe do warsztatu" lub "co jeszcze zrobić".

**Lista kroków**
- [ ] Otwórz `WERYFIKACJA.md` (Michał uzupełnia podczas T8)
- [ ] Przejrzyj wyniki każdej polityki P1–P7
- [ ] Zaznacz: `potwierdzone` / `wymaga konfiguracji` / `do sprawdzenia`
- [ ] Wspólna decyzja z Michałem: które polityki prezentujemy, w jakiej kolejności
- [ ] Zaktualizuj `dokumentacja/README.md` — tabela "Gotowa do prezentacji"

---

## Harmonogram (kolejność zadań)

```
PRZED warsztatem — 1-2 dni wcześniej:

  M1 → M2 → M3        (Panel Enterprise: instancja → zespół → użytkownicy)
       ↓
  M4                   (Decyzja: limity per-user?)
       ↓
  M5                   (Weryfikacja UX P7 z konta User)

PRZED warsztatem — dzień wcześniej:

  M6                   (Zatwierdzenie granic polityk P1–P6)
  M7                   (Ocena scenariuszy UX)

W dniu warsztatu (15 min przed startem):

  M8                   (Wspólny przegląd z Michałem — decyzja o gotowości)
```

---

## Podział zadań Mateusz / Michał

| Obszar | Mateusz | Michał |
|--------|---------|--------|
| Panel Enterprise (budżety, użytkownicy) | ✅ Realizuje | Wspiera pytaniami |
| Konfiguracja techniczna Bob IDE | Zatwierdza granice | ✅ Realizuje |
| Decyzja: limity per-user (P7) | ✅ **Decyduje** | Dokumentuje wynik |
| Ocena UX scenariuszy | ✅ **Ocenia** | Przygotowuje scenariusze |
| WERYFIKACJA.md | Zatwierdza | ✅ Uzupełnia |
| Maszyny wirtualne Windows | Informuje | ✅ Przygotowuje |
| Group Policies (Registry Windows) | — | ✅ Wdraża |

---

## Otwarte decyzje — tylko Mateusz może je podjąć

| Decyzja | Gdzie zapisać wynik |
|---------|-------------------|
| Czy instancja wspiera limity per-user? | `dokumentacja/P7/weryfikacja.md` |
| Jaki scenariusz P7 prezentujemy (per-user vs. zbiorczy)? | `dokumentacja/P7/prezentacja.md` |
| Które polityki (P1–P7) prezentujemy klientom? | `dokumentacja/README.md` — tabela statusów |
| Czy granice odpowiedzialności w trybach Bob IDE są właściwe? | `dokumentacja/P1/weryfikacja.md`, `P2/weryfikacja.md` |

---

## Linki robocze

| Link | Cel |
|------|-----|
| https://bob.ibm.com/admin | Panel IBM Bob Administration |
| https://bob.ibm.com/docs/ide/enterprise/getting-started/users | Zarządzanie użytkownikami |
| https://bob.ibm.com/docs/ide/enterprise/getting-started/teams | Budżety i zespoły |
| https://bob.ibm.com/docs/ide/enterprise/enterprise-index#centralized-management | Kontrola wydatków |
| https://bob.ibm.com/docs/ide/account/bobcoins#monitoring-your-usage | Odczyt zużycia |
| https://github.com/arw-michal/BOB-galaxium-travels | Repozytorium demo |
| `BOB-enterprise/SETUP.md` | Instrukcja konfiguracji (oryginalny dokument) |
| `BOB-enterprise/FLOW.md` | Flow przygotowania i kryteria UX |
| `BOB-enterprise/POLITYKI.md` | Karty polityk P1–P7 |
