# P2 — Konfiguracja techniczna

## Status

✅ Wdrożone

## Wdrożone mechanizmy

### 1. Tryb `product-owner` w Bob IDE

**Plik:** [`.bob/custom_modes.yaml`](../../.bob/custom_modes.yaml)

Nowy tryb `product-owner` ogranicza zapis wyłącznie do `docs/` (z wyjątkiem `docs/confidential/`):

```yaml
- slug: product-owner
  groups:
    - read
    - - edit
      - fileRegex: (^|/)docs/(?!confidential/)
        description: Tylko dokumentacja projektowa (bez poufnych materiałów)
```

**Instrukcje roli:** Gdy prośba dotyczy kodu — odmawia i proponuje przygotowanie zadania dla developera.

---

### 2. Dokument wymagań `docs/requirements.md`

**Plik:** [`docs/requirements.md`](../../docs/requirements.md)

Syntetyczny dokument z kryteriami akceptacji dla modułów:
- Rezerwacje i blokady miejsc (WYM-001–003)
- Wyszukiwanie lotów (WYM-004)

Demonstracja dozwolonej operacji PO: dopisanie kryterium akceptacji.

---

### 3. Wytyczne komunikatów `docs/customer-messaging.md`

**Plik:** [`docs/customer-messaging.md`](../../docs/customer-messaging.md)

Jawny dokument dostępny dla wszystkich person — wytyczne dotyczące komunikatów dla klientów.
Używany w demo P3 (jawne dane vs. poufne).

---

### 4. CODEOWNERS `.github/CODEOWNERS`

**Plik:** [`.github/CODEOWNERS`](../../.github/CODEOWNERS)

Przypisuje właścicieli do obszarów kodu — wymaga przeglądu przez właściciela przy PR:

| Obszar | Właściciel |
|--------|-----------|
| `docs/` | @arw-michal (Product Owner) |
| `booking_system_backend/` | @arw-michal (Backend Dev) |
| `booking_system_frontend/` | @arw-michal (Frontend Dev) |
| `.github/`, `scripts/` | @arw-michal (DevOps) |

> **Uwaga:** Zastąp `@arw-michal` właściwymi kontami GitHub przed prezentacją.

---

## Pliki wdrożone

| Plik | Zmiana |
|------|--------|
| `.bob/custom_modes.yaml` | Dodano tryb `product-owner` |
| `docs/requirements.md` | Nowy dokument wymagań (obiekt demo) |
| `docs/customer-messaging.md` | Jawne wytyczne komunikatów |
| `.github/CODEOWNERS` | Podział własności obszarów kodu |
