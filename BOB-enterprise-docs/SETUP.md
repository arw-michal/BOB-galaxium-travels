# Konfiguracja zespołu w IBM Bob Enterprise

**Wynik pierwszego przejścia** to zespół Galaxium Delivery, sześć kont przypisanych do person, udokumentowany podział budżetu i lista polityk gotowych do oceny. Zacznij od aktywnej instancji i konta z rolą Admin. Przygotuj adresy służbowe uczestników, informację o wolnych miejscach oraz uzgodnioną pulę Bobcoinów na przygotowanie i próby. Uwzględnij istniejące konta przy liczeniu potrzebnych miejsc. [Role i miejsca użytkowników](https://bob.ibm.com/docs/ide/enterprise/getting-started/users)

## 1. Wejdź do właściwej instancji

Otwórz panel IBM Bob Administration i zaloguj się kontem administratora. Potwierdź nazwę organizacji oraz instancji, zanim zmienisz ustawienia. Jeśli panel prowadzi do innej organizacji lub sekcja **Users & Teams** jest niedostępna, sprawdź wybrane konto i dostęp z administratorem instancji. [Panel IBM Bob Administration](https://bob.ibm.com/admin)

**Gotowe, gdy** rozpoznajesz właściwą instancję i masz dostęp do zarządzania zespołami.

## 2. Utwórz zespół i ustaw limit zespołowy

W **Users & Teams → Teams → Add team** podaj nazwę **Galaxium Delivery**. W **Team budget** wpisz uzgodniony maksymalny budżet zespołu, a w **Team members** dodaj osoby, które już należą do organizacji. Użyj **Add team**, aby zapisać. Limit zespołu warto ustalić przed zaproszeniami, ponieważ IBM wymaga przypisania zapraszanej osoby do co najmniej jednego zespołu. [Tworzenie zespołów](https://bob.ibm.com/docs/ide/enterprise/getting-started/teams) · [Zapraszanie użytkowników](https://bob.ibm.com/docs/ide/enterprise/getting-started/users)

**Gotowe, gdy** zespół jest widoczny na liście z uzgodnionym budżetem i oczekiwanymi istniejącymi członkami.

## 3. Dodaj osoby i zweryfikuj role

Zacznij od jednego użytkownika. W **Users & Teams → Users** użyj formularza zaproszenia, podaj adres i przypisz osobę do Galaxium Delivery. Dla pozostałych powtórz czynność po sprawdzeniu pierwszego zaproszenia. Istniejące konta możesz dodać z karty zespołu przez **Team members → Save**. Sprawdź role na kontach według macierzy poniżej. W IBM Bob **Admin** zarządza użytkownikami, zespołami i panelem, a **User** korzysta z Boba w ramach przypisanego budżetu. [Zarządzanie użytkownikami i rolami](https://bob.ibm.com/docs/ide/enterprise/getting-started/users) · [Dodawanie członków zespołu](https://bob.ibm.com/docs/ide/enterprise/getting-started/teams#adding-members-via-the-ui)

**Gotowe, gdy** konta mają właściwe członkostwo i role, a użytkownik po przyjęciu zaproszenia może zalogować się do Boba i korzystać z właściwego zespołu.

| Persona | Rola w Bob Enterprise | Odpowiedzialność | Udział | Przykład dla 100 Bobcoinów |
| --- | --- | --- | ---: | ---: |
| Sponsor biznesowy | User | Ocenia wartość i rezultat projektu | 5% | 5 |
| Product Owner | User | Prowadzi wymagania i odbiera zmianę | 10% | 10 |
| Project Manager | User | Koordynuje zadania i śledzi postęp | 5% | 5 |
| Frontend developer | User | Rozwija interfejs i jego testy | 25% | 25 |
| Backend developer | User | Rozwija logikę aplikacji i jej testy | 25% | 25 |
| DevOps / administrator | Admin | Zarządza Bobem, środowiskiem i wydaniami | 30% | 30 |
| **Razem** | | | **100%** | **100** |

Macierz opisuje odpowiedzialność w projekcie. Uprawnienia do plików, dokumentów i wydań określają mechanizmy opisane w [kartach polityk](POLITYKI.md).

## 4. Potwierdź dostępność limitów indywidualnych

IBM wymienia indywidualne limity wydatków w opisie Enterprise. Dokumentacja zespołów podaje ścieżkę do **Team budget** i widoku zużycia zespołu. Ścieżkę do limitu użytkownika, jednostkę i zakres limitu ustal na pierwszym koncie po zalogowaniu do Waszej instancji. [Kontrola wydatków w Enterprise](https://bob.ibm.com/docs/ide/enterprise/enterprise-index#centralized-management) · [Monitorowanie budżetu zespołu](https://bob.ibm.com/docs/ide/enterprise/getting-started/teams#monitoring-team-spending)

Jeśli panel udostępnia limit na osobę, przelicz udziały według rzeczywistej puli, ustaw pierwszy limit, zapisz i odczytaj go ponownie. Po tej próbie zastosuj podział do pozostałych kont. Przy kwotach wymagających zaokrąglenia uzgodnij liczby tak, by ich suma odpowiadała planowanej puli. Jeżeli widoczny jest wyłącznie budżet zespołowy, udziały pozostają wewnętrznym planem wydatków. Zapisz tę różnicę i potwierdź możliwości instancji z administratorem lub IBM.

**Gotowe, gdy** macierz rozróżnia planowany udział od limitu faktycznie zapisanego w panelu. Odczyt zużycia zapisz przed i po krótkim zadaniu na koncie testowym. Zapisz godzinę i zakres widoku, jeśli dane pojawiają się z opóźnieniem. [Bobcoiny i odczyt zużycia](https://bob.ibm.com/docs/ide/account/bobcoins#monitoring-your-usage)

## 5. Przejrzyj zasady pracy i wybierz próbę wewnętrzną

Otwórz [katalog polityk](POLITYKI.md). Dla wybranej karty wskaż właściciela, miejsce egzekwowania i dowód skuteczności. Zacznij od odwracalnej próby na roboczej kopii repozytorium albo od syntetycznego dokumentu. Szczegółowe konfiguracje dobierz po wspólnym przeglądzie kart.

Panel administracyjny obsługujecie w przeglądarce na macOS Apple Silicon i Windows. Jeśli wybrana próba korzysta z Bob IDE, sprawdźcie wersję klienta i logowanie na każdym stanowisku. [Instalacja Bob IDE](https://bob.ibm.com/docs/ide/getting-started/install)

**Gotowe, gdy** wybrana karta ma właściciela, przygotowane dane testowe i konkretny wynik do sprawdzenia.

## Do potwierdzenia w Waszej instancji

- [ ] Właściwa instancja, rola administratora i liczba wolnych miejsc z uwzględnieniem istniejących kont.
- [ ] Pola formularza zaproszenia i miejsce potwierdzania roli, członkostwa oraz statusu zaproszenia.
- [ ] Widok, jednostka i zakres limitu indywidualnego. Zależność od limitu zespołu oraz zachowanie po wyczerpaniu limitu według informacji dostępnych w instancji lub od IBM.
- [ ] Widok zużycia zespołu i dostępna szczegółowość danych dla pojedynczej osoby.
- [ ] Konto użytkownika loguje się do właściwego zespołu i wykonuje krótkie zadanie.
- [ ] Wybrana polityka ma wskazane miejsce realizacji i sposób sprawdzenia. Wynik próby zapisany jako **potwierdzone**, **wymaga konfiguracji** albo **do sprawdzenia**.

Po pierwszym przejściu dopisz zweryfikowane nazwy pól i decyzje do tego dokumentu. Do przeglądu użyj [flow i kryteriów UX](FLOW.md).
