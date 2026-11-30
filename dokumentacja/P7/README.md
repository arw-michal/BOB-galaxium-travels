# P7 — Kontrola kosztów

## Opis polityki

| Pole | Treść |
|------|-------|
| **Cel** | Administrator ustala budżet i obserwuje zużycie. Użytkownicy pracują w ramach przydzielonego limitu. |
| **Admin (ustawia budżet)** | **Mateusz** (`mateusz.paszkiewicz@ibm.com`) |
| **Persona demo (User)** | **Natalia** (`natalia.b.fe.bob@wp.pl`) — Frontend Developer (25 Bobcoinów) |
| **Dozwolone** | Mateusz ustawia budżet zespołu. Natalia wykonuje zadanie w ramach swojego limitu. |
| **Niedozwolone** | Natalia próbuje zmienić budżet zespołu z konta User. |
| **Oczekiwana reakcja** | Panel pokazuje budżet i zużycie. Próba dostępu do ustawień budżetu z konta User jest zablokowana (brak sekcji admin). |

## Budżet zespołu Galaxium Delivery

| Persona | Email | Rola Bob Enterprise | Budżet |
|---------|-------|---------------------|--------|
| Ewa | ewa.m.biz.bob@wp.pl | User | 5 Bobcoinów |
| Olga | olga.z.po.bob@wp.pl | User | 10 Bobcoinów |
| Piotr | piotr.w.pm.bob@wp.pl | User | 5 Bobcoinów |
| Natalia | natalia.b.fe.bob@wp.pl | User | 25 Bobcoinów |
| Bartosz | bartosz.m.be.bob@wp.pl | User | 25 Bobcoinów |
| Dawid | dawid.l.ops.bob@wp.pl | User | 30 Bobcoinów |
| **Razem** | | | **100 Bobcoinów** |

## Podział odpowiedzialności w projekcie

| Osoba | Email | Rola |
|-------|-------|------|
| **Mateusz** | mateusz.paszkiewicz@ibm.com | **Admin** — konfiguruje budżety w panelu Enterprise |
| **Michał** | michal.wojtkowiak@arrow.com | Weryfikacja UX z perspektywy konta User |
| **Natalia** | natalia.b.fe.bob@wp.pl | **Persona demo** — konto User, brak dostępu do panelu Admin |
