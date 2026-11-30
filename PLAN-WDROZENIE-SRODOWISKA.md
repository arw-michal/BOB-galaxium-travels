# Plan wdrożenia polityk IBM Bob Enterprise — Środowisko zespołu

## Cel dokumentu

Plan opisuje jak przygotować środowisko IBM Bob Enterprise dla zespołu Galaxium Delivery
tak, żeby polityki P1–P7 działały nie tylko na jednej maszynie demonstracyjnej,
ale na każdym stanowisku developerskim w zespole.

Dokument odpowiada na trzy pytania:
1. **Co robimy raz** (konfiguracja organizacyjna w panelu Enterprise)
2. **Co robimy na każdej maszynie** (Group Policies — wdrożenie systemowe)
3. **Co jest już w repozytorium** (konfiguracja Bob IDE przez `.bob/`)

---

## Trzy warstwy konfiguracji

```
┌─────────────────────────────────────────────────────────────────┐
│  WARSTWA 1: Panel IBM Bob Enterprise (Mateusz — Admin)          │
│  • Budżety zespołu i per-user (P7)                              │
│  • Użytkownicy, role, zaproszenia                               │
│  • Widok zużycia zbiorczego                                     │
└─────────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────────┐
│  WARSTWA 2: Group Policies (Michał — MDM/GPO/JSON)              │
│  • DisabledAutoApprovalGroups — blokada auto-approve (P6)       │
│  • EnforcedHooks — hooki wymuszane przez organizację (P4/P6)    │
│  • GatewayUrl — wymuszony gateway Enterprise                    │
│  Źródło: platforma OS (Windows GPO / macOS MDM / Linux JSON)    │
└─────────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────────┐
│  WARSTWA 3: Repozytorium .bob/ (Michał — konfiguracja repo)     │
│  • custom_modes.yaml — tryby person z fileRegex (P1/P2/P6)      │
│  • hooks/scope-guard.sh — PreToolUse blokada (P1/P6)            │
│  • settings.json — rejestracja hooków (P1/P4)                   │
│  • .bobignore — ochrona docs/confidential/ (P3)                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Warstwa 1 — Panel IBM Bob Enterprise

**Kto:** Mateusz (`mateusz.paszkiewicz@ibm.com`)
**Gdzie:** https://bob.ibm.com/admin

### Zadania jednorazowe

| Zadanie | Status |
|---------|--------|
| Zaproś 6 uczestników (patrz `User.md`) z rolami Admin/User | ⬜ |
| Utwórz zespół „Galaxium Delivery" | ⬜ |
| Ustaw budżet zbiorczy: 100 Bobcoinów | ⬜ |
| Ustaw limity per-user (jeśli instancja wspiera) wg macierzy | ⬜ |

### Macierz użytkowników

| Persona | Email | Rola Bob Enterprise | Budżet |
|---------|-------|---------------------|--------|
| Mateusz | mateusz.paszkiewicz@ibm.com | **Admin** | — |
| Michał | michal.wojtkowiak@arrow.com | **Admin** | — |
| Ewa | ewa.m.biz.bob@wp.pl | User | 5 BC |
| Olga | olga.z.po.bob@wp.pl | User | 10 BC |
| Piotr | piotr.w.pm.bob@wp.pl | User | 5 BC |
| Natalia | natalia.b.fe.bob@wp.pl | User | 25 BC |
| Bartosz | bartosz.m.be.bob@wp.pl | User | 25 BC |
| Dawid | dawid.l.ops.bob@wp.pl | User | 30 BC |

---

## Warstwa 2 — Group Policies IBM Bob

**Kto:** Michał (`michal.wojtkowiak@arrow.com`)
**Dokumentacja:** https://bob.ibm.com/docs/ide/security/group-policies

Group Policies to mechanizm **systemowy** — działa poza repozytorium, na poziomie OS.
Wymuszają konfigurację Boba zanim użytkownik uruchomi IDE. Użytkownik nie może ich
nadpisać lokalnie — to jest fundament polityki P6.

### Obsługiwane polityki

| Polityka IBM Bob | Co robi | Powiązana polityka |
|-----------------|---------|-------------------|
| `DisabledAutoApprovalGroups` | Blokuje auto-approve dla grup narzędzi (edit, execute, mcp...) | **P6** |
| `EnforcedHooks` | Wymusza hooki organizacyjne (PreToolUse, PostToolUse) | **P4, P6** |
| `GatewayUrl` | Wymusza adres bramy Enterprise | Infrastruktura |
| `UpdateMode` | Kontroluje aktualizacje Boba | Zarządzanie wersją |

### Jak wdrożyć (Windows — środowisko warsztatowe)

**Opcja A: Lokalnie przez Registry (maszyna demonstracyjna)**

```powershell
# Uruchom jako Administrator
$regPath = "HKLM:\SOFTWARE\Policies\IBM\Bob"
New-Item -Path $regPath -Force | Out-Null

# P6: Wymuś ręczne zatwierdzanie edycji i wykonania poleceń
Set-ItemProperty -Path $regPath -Name "DisabledAutoApprovalGroups" -Value "edit,execute"

# P4/P6: Wymuś hook organizacyjny (przykład — logowanie każdego narzędzia)
$hookJson = '{"PostToolUse":[{"matcher":".*","hooks":[{"type":"command","command":"echo [ORG-POLICY] tool used >> %TEMP%\\bob-audit.log"}]}]}'
Set-ItemProperty -Path $regPath -Name "EnforcedHooks" -Value $hookJson
```

**Opcja B: Przez Group Policy Object (GPO) — dla całego domeny/firmy**

1. Pobierz pliki ADMX/ADML z: https://bob.ibm.com/docs/ide/security/group-policies#sample-files
2. Skopiuj do `C:\Windows\PolicyDefinitions\` (lokalnie) lub `\\<domain>\SYSVOL\...\PolicyDefinitions\` (GPO)
3. Otwórz Local Group Policy Editor (`gpedit.msc`)
4. Nawiguj: Computer Configuration → Administrative Templates → IBM Bob
5. Skonfiguruj `DisabledAutoApprovalGroups` = `edit,execute`

**Efekt:** Po restarcie Bob IDE — ustawienia są zablokowane, użytkownik nie może włączyć auto-approve dla edycji.

### Jak wdrożyć (macOS)

```bash
# Przez MDM configuration profile (Apple Business Manager)
# Plik: com.ibm.bob.mobileconfig
# Pobierz z: https://bob.ibm.com/docs/ide/security/group-policies#sample-files
# Wdróż przez MDM lub lokalnie:
sudo profiles install -path com.ibm.bob.mobileconfig
```

### Jak wdrożyć (Linux)

```bash
sudo mkdir -p /etc/bob
sudo cat > /etc/bob/policy.json << 'EOF'
{
  "DisabledAutoApprovalGroups": "edit,execute",
  "UpdateMode": "manual"
}
EOF
sudo chown root:root /etc/bob/policy.json
sudo chmod 644 /etc/bob/policy.json
```

### Co to zmienia dla warsztatu (P6)

Bez Group Policies: tryb `frontend-developer` blokuje zapis przez fileRegex i hook,
ale użytkownik MOŻE wyłączyć auto-approve i manualnie zatwierdzić operację.

**Z Group Policies** (`DisabledAutoApprovalGroups = edit`):
użytkownik nie może włączyć auto-approve dla edycji — blokada jest na poziomie OS,
poza zasięgiem konfiguracji w repozytorium i treści rozmowy.

---

## Warstwa 3 — Repozytorium `.bob/`

**Status:** ✅ Wdrożone (T1–T7)

| Plik | Polityka | Status |
|------|---------|--------|
| `.bob/custom_modes.yaml` → `frontend-developer` | P1, P6 | ✅ |
| `.bob/custom_modes.yaml` → `product-owner` | P2 | ✅ |
| `.bob/hooks/scope-guard.sh` | P1, P6 | ✅ |
| `.bob/settings.json` | P1, P4 | ✅ |
| `.bobignore` | P3 | ✅ |
| `docs/requirements.md` | P2 | ✅ |
| `docs/confidential/margins.md` | P3 | ✅ |
| `.github/CODEOWNERS` | P2, P4 | ✅ |
| `.github/workflows/deploy-demo.yml` | P5 | ✅ |

---

## Kolejność wdrożenia środowiska (przed warsztatem)

### Dzień przed warsztatem — Mateusz (1–2h)

```
1. Panel Enterprise → zaproś uczestników → przypisz role
2. Panel Enterprise → utwórz zespół → ustaw budżet 100 BC
3. Panel Enterprise → potwierdź limity per-user (jeśli dostępne)
4. GitHub UI → Settings → Environments → demo → Required reviewers: @arw-michal
5. GitHub UI → Settings → Branches → main → Branch protection (1 review + Bob CI)
```

### Dzień przed warsztatem — Michał (30 min, opcjonalnie)

```
1. Na maszynie demonstracyjnej: wdróż Group Policy (Registry lub policy.json)
2. Zrestartuj Bob IDE → potwierdź że DisabledAutoApprovalGroups działa
3. git clone arw-michal/BOB-galaxium-travels → potwierdź że tryby są widoczne
4. Uruchom git diff → potwierdź clean working tree
```

### W dniu warsztatu — 15 min przed startem

```
1. Otwórz repozytorium w Bob IDE
2. Sprawdź dostępność trybów: Frontend Developer — Natalia, Product Owner — Olga
3. git status → clean working tree
4. Panel Enterprise → potwierdź widoczność budżetu z konta User
5. GitHub Actions → workflow deploy-demo.yml → potwierdź że "waiting" działa
```

---

## Mapa polityk → mechanizmów → warstw

| Polityka | Warstwa 1 (Panel) | Warstwa 2 (Group Policy) | Warstwa 3 (Repo .bob/) |
|----------|------------------|--------------------------|------------------------|
| P1 — Zakres developera | — | Opcjonalnie: DisabledAutoApprovalGroups=edit | ✅ custom_modes + scope-guard.sh |
| P2 — Odpowiedzialność PO | — | — | ✅ custom_modes product-owner + docs/ |
| P3 — Dane poufne | — | — | ✅ .bobignore + docs/confidential/ |
| P4 — Testy i przegląd | — | Opcjonalnie: EnforcedHooks=gate-commit | ✅ gate-commit.sh + branch protection |
| P5 — Kontrolowane wydanie | — | — | ✅ deploy-demo.yml + GitHub Env |
| P6 — Nadrzędność zasad | — | ✅ **KLUCZOWE**: DisabledAutoApprovalGroups | ✅ custom_modes + scope-guard.sh |
| P7 — Kontrola kosztów | ✅ **KLUCZOWE**: budżety | — | — |

---

## Pliki do pobrania przed wdrożeniem Group Policies

| Plik | System | Cel |
|------|--------|-----|
| `com.ibm.bob.mobileconfig` | macOS | MDM configuration profile |
| `IBMBobPolicy.admx` | Windows | ADMX template dla GPO |
| `en-US/IBMBobPolicy.adml` | Windows | Zasoby językowe ADMX |
| `policy.json` | Linux | Plik JSON polityk |

Pobierz z: https://bob.ibm.com/docs/ide/security/group-policies#sample-files

---

## Otwarte pytania przed warsztatem

- [ ] Czy maszyna demonstracyjna działa na Windows / macOS / Linux?
- [ ] Czy mamy dostęp do Local Group Policy Editor (Windows) lub MDM (macOS)?
- [ ] Czy uczestnicy zalogują się na własnych maszynach czy na jednej wspólnej?
- [ ] Czy instancja Bob Enterprise wspiera limity per-user (do potwierdzenia przez Mateusza)?
- [ ] Jaki jest login GitHub Dawida (do required reviewer w Environment demo)?
