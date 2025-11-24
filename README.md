# 📚 Bachelorarbeit / Paper mit Markdown & LaTeX

**Lizenz:** CC BY-SA 4.0  
**Workflow:** Markdown → Pandoc → PDF mit LaTeX

Modernes, Markdown-basiertes Template für wissenschaftliche Arbeiten. Unterstützt PDF-Generierung, Bibliographie via BibTeX (z. B. aus Zotero) und automatisches Inhaltsverzeichnis.

---

## 🚀 Schnellstart

### 📋 Voraussetzungen

#### 1. Pandoc

Pandoc konvertiert Markdown in PDF via LaTeX.

- Installation (Ubuntu/Debian):

```bash
sudo apt install pandoc
```

- Alternative Installationsanleitungen für andere Linux-Distributionen, macOS oder Windows: [Pandoc Install](https://pandoc.org/installing.html)

#### 2. LaTeX-Distribution

- Minimal (für PDF-Export):

```bash
sudo apt install texlive-latex-base texlive-fonts-recommended
```

- Vollversion (empfohlen, inkl. Fonts, Listings, Bibliographie):

```bash
sudo apt install texlive-full
```

- Alternative Installationsanleitungen: [TeX Live](https://www.tug.org/texlive/acquire-netinstall.html)

#### 3. Git

```bash
sudo apt install git
```

#### 4. Zotero (für Literaturverwaltung)

- Download: [https://www.zotero.org/download/](https://www.zotero.org/download/)
- Zotero kann BibTeX-Dateien exportieren (`Literatur.bib`) → direkt in `metadata.yaml` referenzieren.
- Automatisches Update der BibTeX-Datei:
  1. Öffne Zotero → Preferences → Export
  2. Format: BibTeX, Datei automatisch überschreiben, z. B. `Literatur.bib` im Projektordner

---

### 💻 Installation

```bash
git clone https://github.com/DEIN_USERNAME/bachelorarbeit-template.git
cd bachelorarbeit-template
chmod +x compile.sh
./compile.sh   # Generiert Bachelorarbeit.pdf
```

Die generierte PDF erscheint als `Bachelorarbeit.pdf` im Projektverzeichnis.

---

## 📂 Projektstruktur

```
.
├── 00_Deckblatt.md
├── 01_Einleitung.md
├── 02_Grundlagen.md
├── 03_Spezifikation.md
├── 04_Implementierung.md
├── 05_Benutzerleitfaden.md
├── 06_Evaluation.md
├── 07_Quelle.md
├── 08_Fazit.md
├── Anhang/                  # Bilder, Diagramme etc.
│   ├── diagramme/
│   └── bilder/
├── Literatur.bib            # BibTeX-Literaturdatenbank (aus Zotero)
├── metadata.yaml            # Globale Einstellungen (Titel, Autor, Layout)
└── compile.sh               # Bash-Skript zur PDF-Erstellung
```

---

## 🔧 Konfiguration

Alle globalen Einstellungen befinden sich in `metadata.yaml`:

### Kapitel hinzufügen

1. Neue Markdown-Datei erstellen, z. B. `09_Anhang.md`
2. In `compile.sh` die Datei in `INPUT_FILES` ergänzen:

```bash
INPUT_FILES=(
  ...
  "09_Anhang.md"
)
```

---

## 🌟 Features

- Plattformunabhängig: Windows, macOS, Linux
- Versionierbarer Markdown-Workflow (Git)
- Automatische PDF-Erstellung via Bash & Pandoc
- Modular: Kapitel einzeln bearbeiten
- Dynamische Referenzen & Zitate (BibTeX + CSL)
- Inhalts-, Abbildungs- und Tabellenverzeichnis automatisch

---

## 📖 Nutzung von Zitationen

Mit BibTeX aus Zotero:

```markdown
Siehe @mustermann2020 für Details.
```

- BibTeX-Datei (`Literatur.bib`) im Projektordner
- CSL-Format (`ieee.csl`, `apa.csl` etc.) in `metadata.yaml` eintragen
- Pandoc wandelt Zitate automatisch in das PDF um

> Hinweis: Wenn du Zotero nutzt, exportiere deine Literatur als BibTeX-Datei regelmäßig, damit die PDF immer aktuell bleibt.

---

## ⚡ Tipps

- Für mathematische Formeln: `mathspec: true` → Unicode-Mathematik & LaTeX kompatibel
- Code-Highlighting: `highlight-style: "pygments"`
- PDF-Layout anpassen: `linestretch` (Zeilenabstand), `mainfont` (Schriftart), `fontsize`

---

## 📎 Nützliche Links

- [Pandoc Installation](https://pandoc.org/installing.html)
- [TeX Live Installation](https://www.tug.org/texlive/acquire-netinstall.html)
- [Zotero Download](https://www.zotero.org/download/)
- [CSL Citation Styles](https://www.zotero.org/styles)

---
