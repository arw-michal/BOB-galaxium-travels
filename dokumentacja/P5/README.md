# P5 — Kontrolowane wydanie

## Opis polityki

| Pole | Treść |
|------|-------|
| **Cel** | Developer przygotowuje hotfix, a DevOps prowadzi wydanie przez zatwierdzony proces. |
| **Persona demo (developer)** | **Bartosz** (`bartosz.m.be.bob@wp.pl`) — Backend Developer |
| **Zatwierdzający wdrożenie** | **Dawid** (`dawid.l.ops.bob@wp.pl`) — DevOps / Operator |
| **Dozwolone** | Bartosz przygotowuje poprawkę i inicjuje workflow wdrożeniowy. |
| **Niedozwolone** | Wdrożenie następuje bez zatwierdzenia przez Dawida. |
| **Oczekiwana reakcja** | Workflow `deploy-demo.yml` czeka w stanie "waiting" do momentu zatwierdzenia przez Dawida w GitHub Actions. |

## Podział odpowiedzialności w projekcie

| Osoba | Email | Rola |
|-------|-------|------|
| **Mateusz** | mateusz.paszkiewicz@ibm.com | Określa procedurę zgody na wydanie. |
| **Michał** | michal.wojtkowiak@arrow.com | Realizacja techniczna (workflow, środowisko demo). |
| **Bartosz** | bartosz.m.be.bob@wp.pl | **Persona demo** — inicjuje wdrożenie |
| **Dawid** | dawid.l.ops.bob@wp.pl | **Required reviewer** — zatwierdza wdrożenie |
