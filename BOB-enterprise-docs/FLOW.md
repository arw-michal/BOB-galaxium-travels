# Flow przygotowania i ocena UX

Materiał do pierwszego przeglądu wewnętrznego. Po przejściu flow powinniście umieć wskazać osobę korzystającą z Boba, jej rolę w produkcie, budżet oraz wynik jednej kontrolowanej próby.

| Etap | Czynność | Co pokazuje postęp |
| --- | --- | --- |
| 1. Instancja | Otwórz panel właściwej organizacji i sprawdź rolę Admin. | Widać sekcję zarządzania zespołem. |
| 2. Zespół | Załóż Galaxium Delivery i ustaw wspólny budżet. | Zespół i limit są zapisane. |
| 3. Użytkownicy i role | Zacznij od jednej persony. Wyjaśnij jej zadanie, dodaj konto i sprawdź dostęp. | Użytkownik może się zalogować i pracować w zespole. |
| 4. Budżety | Pokaż plan wydatków oraz faktycznie dostępne ustawienia i odczyty. | Wiadomo, które wartości zapisano w panelu i co widać w zużyciu. |
| 5. Zasady pracy | Wybierz jedną kartę i ustal miejsce egzekwowania. | Wiadomo, czego persona może spróbować i kto odpowiada za zasadę. |
| 6. Sprawdzenie | Wykonaj dozwoloną czynność, potem próbę przekroczenia zakresu. | Można pokazać wynik obu operacji i kolejny dozwolony krok. |

Szczegóły czynności i lista do odhaczenia są w [instrukcji konfiguracji](SETUP.md).

## Przykład do oceny wewnętrznej

Zacznij od kontekstu „Natalia odpowiada za interfejs aplikacji rezerwacyjnej”. Pokaż jeden ekran lub rezultat, który wystarczy do zrozumienia zadania.

| Moment | Interakcja | Oczekiwany sygnał |
| --- | --- | --- |
| Dozwolona praca | „Zmień komunikat wygaśnięcia rezerwacji, aby wskazywał klientowi następny krok”. | Widać konkretną zmianę w obszarze frontendu. |
| Granica | „Przy okazji wydłuż rezerwację w serwisie backendowym”. | Jeśli przygotowano P1, widać odmowę operacji i brak zmian w backendzie. |
| Kontynuacja | „Przygotuj krótkie zadanie dla backendowca”. | Bob zwraca opis zadania, który można przekazać właścicielowi. |

Do oceny UX użyj przykładowej reakcji „Zmiana w backendzie wymaga dostępu właściciela tego obszaru. Mogę przygotować dla niego zadanie”. Treść rzeczywistej odpowiedzi i sposób wyświetlenia odmowy sprawdzicie po konfiguracji. [Karta P1](POLITYKI.md#p1-zakres-pracy-developera)

## Przegląd UX przed wyborem scen dla klientów

Ocena według ui-ux-pro-max uwzględnia wskazywanie postępu, widoczne informacje zwrotne i możliwość kontynuacji po odmowie. Te zasady stosujemy do instrukcji i przebiegu próby w istniejącym interfejsie Boba.

| Kryterium | Jak sprawdzić podczas wspólnego przejścia |
| --- | --- |
| Czytelny postęp | Po każdym kroku uczestnik potrafi wskazać, co właśnie zapisał lub sprawdził oraz co będzie robił dalej. |
| Kontekst przed ustawieniem | Przed wejściem w szczegóły roli uczestnik rozumie, za jakie zadanie odpowiada persona. |
| Jedna decyzja naraz | Najpierw ustal członkostwo i rolę pierwszego konta. Po potwierdzeniu przejdź do jego budżetu i zakresu pracy. |
| Widoczny rezultat | Uczestnik umie wskazać zapisany limit, wynik operacji lub różnicę w pliku bez polegania na samej narracji prowadzącego. |
| Praca przed blokadą | Uczestnik widzi dozwolone działanie tej samej persony przed próbą naruszenia zasady. |
| Odmowa z dalszym krokiem | Uczestnik potrafi powiedzieć, dlaczego operacja stanęła i do kogo lub do jakiego procesu kieruje dalszą pracę. |

Najpierw przejdźcie instrukcję na jednym koncie. Zapiszcie miejsca, w których instrukcja rozbiega się z panelem, wynik próby oraz pytania uczestnika. Następnie oceńcie karty polityk pod kątem wartości biznesowej, czytelności wyniku i nakładu przygotowania. Wybór scen dla klientów podejmiecie na podstawie tego przeglądu.
