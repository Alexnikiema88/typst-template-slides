# Typst-Folienvorlage Hochschule Coburg

Präsentationsvorlage für [Typst](https://typst.app) im Corporate Design der Hochschule Coburg – nachgebaut nach der offiziellen PowerPoint-Vorlage (`Praesentationsvorlage_Hochschule_Coburg_DE/ENG.potx`) und dem *HOW-TO Folienmaster*.

- Alle Layouts der PowerPoint-Vorlage: Titel-, Kapitel-, Inhalts-, Zwischentitel- und Schlussfolie
- Maße, Farben und Schriftgrößen 1:1 aus der Vorlage übernommen
- Deutsch und Englisch (Logo, Schlussfolie, Silbentrennung)
- Fußzeile mit Seitenzahl, Datum, Name und Titel
- Einfache Befehle für Architektur- und Datenflussdiagramme, exportierbar für PowerPoint

---

## Inhalt

- [Schnellstart](#schnellstart)
- [Installation](#installation)
- [Projektstruktur](#projektstruktur)
- [Folientypen](#folientypen)
- [Texte, Listen, Bilder](#texte-listen-bilder)
- [Diagramme](#diagramme)
- [Diagramme für PowerPoint exportieren](#diagramme-für-powerpoint-exportieren)
- [Präsentieren](#präsentieren)
- [Design anpassen](#design-anpassen)
- [Module im Überblick](#module-im-überblick)

---

## Schnellstart

**Voraussetzungen:** VS Code mit der Erweiterung Tinymist und die Schrift Roboto – siehe [Installation](#installation).

**In VS Code arbeiten**

1. **Datei → Ordner öffnen…** → den Projektordner `typst-template-slides` öffnen (den ganzen Ordner, nicht nur `main.typ`)
2. `main.typ` öffnen
3. **Live-Vorschau:** `Strg+K`, dann `V` (macOS: `Cmd+K`, dann `V`) – aktualisiert sich beim Tippen
4. **PDF erzeugen:** `Strg+Shift+P` (macOS: `Cmd+Shift+P`) → **„Typst: Export the Opened File as PDF“**
   → `main.pdf` liegt im Projektordner

PDF automatisch bei jedem Speichern: Einstellungen (`Strg+,`) → nach `tinymist.exportPdf` suchen → **onSave**.

**Minimale Präsentation** (`main.typ`)

```typst
#import "theme/lib.typ": *

#show: hs-theme.with(
  lang: "de",                    // "de" oder "en"
  title: [Mein Vortrag],
  short-title: [Kurztitel],      // optional, für die Fußzeile
  subtitle: [Untertitel],        // optional, sonst steht der Name auf der Titelfolie
  author: [Vorname Nachname],
  date: datetime.today(),        // oder datetime(year: 2026, month: 1, day: 20), [Text], none
)

#title-slide()

#content-slide(title: [Einleitung])[
  - Erster Punkt
  - Zweiter Punkt
]

#closing-slide()
```

---

## Installation

Benötigt werden nur **VS Code**, die Erweiterung **Tinymist** und die Schrift **Roboto**.
Tinymist bringt den Typst-Compiler schon mit. Die Diagramm-Pakete (fletcher, CeTZ) lädt Typst beim ersten Öffnen automatisch herunter (Internetverbindung nötig).

### 1. VS Code

| System | Installation |
|---|---|
| Windows | [code.visualstudio.com](https://code.visualstudio.com) herunterladen – oder in PowerShell: `winget install --id Microsoft.VisualStudioCode` |
| macOS | [code.visualstudio.com](https://code.visualstudio.com) herunterladen – oder: `brew install --cask visual-studio-code` |
| Linux (Ubuntu/Debian) | `sudo snap install code --classic` – oder `.deb` von [code.visualstudio.com](https://code.visualstudio.com) |

### 2. Erweiterung Tinymist

Gleich auf allen Systemen:

1. In VS Code links auf **Erweiterungen** klicken (`Strg+Shift+X`, macOS: `Cmd+Shift+X`)
2. Nach **Tinymist Typst** suchen → **Installieren**

Oder im Terminal: `code --install-extension myriad-dreamin.tinymist`

### 3. Schrift Roboto

Benötigt werden die Schnitte Light, Regular, Medium und Bold.

| System | Installation |
|---|---|
| Windows | Roboto von [Google Fonts](https://fonts.google.com/specimen/Roboto) herunterladen, ZIP entpacken, alle `.ttf`-Dateien markieren → Rechtsklick → **Für alle Benutzer installieren** |
| macOS | Roboto von [Google Fonts](https://fonts.google.com/specimen/Roboto) herunterladen, `.ttf`-Dateien doppelklicken → **Installieren** (Schriftsammlung) – oder: `brew install --cask font-roboto` |
| Linux (Ubuntu/Debian) | `sudo apt install fonts-roboto` |
| Linux (Fedora) | `sudo dnf install google-roboto-fonts` |

Nach der Installation VS Code neu starten.
Wird Roboto nicht gefunden, erscheint in VS Code unter **Probleme** (`Strg+Shift+M`) die Warnung `unknown font family: roboto` und die Vorschau zeigt eine Ersatzschrift.

### Optional: Typst für die Kommandozeile

Nur nötig, wenn du ohne VS Code im Terminal kompilieren willst:

| System | Befehl |
|---|---|
| Windows | `winget install --id Typst.Typst` |
| macOS | `brew install typst` |
| Linux (Ubuntu/Debian) | `sudo snap install typst` |

```bash
typst watch main.typ      # erzeugt main.pdf und aktualisiert bei jedem Speichern
typst compile main.typ    # einmalig
```

---

## Projektstruktur

```
typst-template-slides/
├── main.typ                 ← deine Präsentation (nur Inhalt)
├── theme/                   ← das Design
│   ├── lib.typ              ← Einstiegspunkt: importiert alles + hs-theme()
│   ├── colors.typ           ← Farbpalette und Farbrollen
│   ├── fonts.typ            ← Schrift, Schnitte, Größen, Abstände
│   ├── layout.typ           ← Folienformat und Positionen aller Elemente
│   ├── assets.typ           ← Pfade zu Logos, Hintergründen, Bildern
│   ├── components.typ       ← Bausteine: Titel, Logo, Signet, Fußzeile …
│   ├── diagrams.typ         ← Diagramm-Befehle (component, database, flow …)
│   └── slides/
│       ├── title.typ        ← Titel- und Kapitelfolien
│       ├── content.typ      ← Inhaltsfolien (1-/2-spaltig, Vergleich, leer)
│       ├── section.typ      ← Zwischentitel
│       └── closing.typ      ← Schlussfolie
├── diagrams/                ← eigene Diagramme (je eine Datei)
│   ├── architecture.typ
│   └── dataflow.typ
├── assets/                  ← Bilder
│   ├── logos/               ← Logo DE/EN (weiß/rot, SVG+PNG), CO-Signet
│   ├── backgrounds/         ← Verlauf (Vollbild, Streifen)
│   └── images/              ← Fotos – eigene Bilder hier ablegen
└── README.md
```

**Abhängigkeiten der Module** (nur in eine Richtung, keine Ringimporte):

```
colors · fonts · layout · assets      ← Basismodule, importieren nichts
            ↓
        components                    ← Bausteine
            ↓
   slides/*  ·  diagrams              ← Folien und Diagramme
            ↓
          lib.typ                     ← sammelt alles
            ↓
          main.typ                    ← importiert nur lib.typ
```

---

## Folientypen

| Befehl | Layout in der PowerPoint-Vorlage |
|---|---|
| `title-slide()` | Titelfolie (Daten aus `hs-theme`) |
| `chapter-slide(title:, subline:)` | Kapitelfolie: Verlauf, weißes Logo |
| `chapter-image-slide(title:, subline:, photo:)` | Kapitelfolie mit Bild |
| `content-slide(title:)[…]` | Titel und Inhalt / Nur Titel |
| `two-column-slide(title:)[…][…]` | Zwei Inhalte |
| `compare-slide(title:, left-heading:, right-heading:)[…][…]` | Vergleich |
| `blank-slide[…]` | Leer (Fußbalken + Signet, freie Fläche) |
| `section-slide(title:, subline:)` | Zwischentitel |
| `closing-slide(message:, subline:, web:)` | Schlussfolie |

### Beispiele

```typst
// Titelfolie – nimmt Titel, Untertitel/Name aus hs-theme
#title-slide()
#title-slide(photo: images.campus)          // Variante mit Foto

// Kapitel
#chapter-slide(title: [Einleitung], subline: [Worum es geht])
#chapter-image-slide(
  title: [Labor],
  subline: [Versuchsaufbau],
  photo: path("assets/images/labor.jpg"),  // eigenes Foto
)

// Inhalt
#content-slide(title: [Ziele])[
  Einleitender Text.
  - Punkt 1
    - Unterpunkt
]

#two-column-slide(title: [Vorher / Nachher])[
  Linke Spalte
][
  Rechte Spalte
]

#compare-slide(title: [Vergleich], left-heading: [Typst], right-heading: [PowerPoint])[
  - textbasiert
][
  - grafisch
]

#blank-slide[
  #align(center + horizon, image("assets/images/poster.png", height: 100%))
]

// Zwischentitel
#section-slide(title: [Methodik], subline: [Wie wir vorgegangen sind])

// Schluss – Standardtext: „Vielen Dank für Ihre Aufmerksamkeit“
#closing-slide()
#closing-slide(message: [Fragen?], subline: [Ich freue mich auf die Diskussion])
#closing-slide(web: none)                   // ohne Web-Adresse
```

**Hinweise**

- Titel werden automatisch in **VERSALIEN** gesetzt (CD-Vorgabe).
- Zu langer Inhalt läuft automatisch auf einer weiteren Folie mit gleichem Titel weiter.
- Bei der Schlussfolie gilt: Parameter weglassen → Standardtext der Sprache, eigener Inhalt → ersetzt ihn, `none` → ausgeblendet.

---

## Texte, Listen, Bilder

| Eingabe | Ergebnis |
|---|---|
| Normaler Text | Roboto Light, 20 pt, Grau |
| `*wichtig*` | Hervorhebung (Roboto Regular) |
| `#link("https://…")[Text]` | Link (Roboto Medium Italic) |
| `- Punkt` | Aufzählung mit „•“, Ebenen 20 / 18 / 16 / 14 / 12 pt |
| `+ Punkt` | nummerierte Liste |
| `= Überschrift` | Zwischenüberschrift im Folieninhalt |
| `\@` | @-Zeichen (z. B. in E-Mail-Adressen) |

**Bilder** unter `assets/images/` ablegen und mit relativem Pfad (ab `main.typ`) einbinden:

```typst
#image("assets/images/foto.jpg", width: 60%)

#figure(
  image("assets/images/foto.jpg", width: 60%),
  caption: [Bildunterschrift],
)
```

Formate: PNG, JPG, GIF, SVG, PDF. Für Grafiken am besten SVG.

**Fußzeile während des Vortrags ändern:**

```typst
#footer-meta.update(m => (..m, short-title: [Kapitel 2]))
```

---

## Diagramme

Mit `theme/diagrams.typ` (basiert auf dem Paket [fletcher](https://typst.app/universe/package/fletcher), wird automatisch geladen):

```typst
#hs-diagram(
  actor((0, 1), [Nutzer], name: <user>),
  group((<web>, <api>), [Backend], at: (1, 0.45)),
  component((1, 1), [Web-App], name: <web>),
  service((2, 1), [REST-API], name: <api>),
  database((3, 1), [Datenbank], name: <db>),

  flow(<user>, <web>, [HTTPS]),
  flow(<web>, <api>, [JSON]),
  flow(<api>, <db>, [SQL]),
)
```

- **Position** `(Spalte, Zeile)`: `(0, 0)` oben links, Halbschritte wie `(1.5, 0)` erlaubt
- **Name** `name: <xyz>`: damit können Pfeile auf das Element zeigen

### Elemente

| Befehl | Aussehen | Verwendung |
|---|---|---|
| `component(pos, [Text])` | heller Kasten | Modul, Anwendung |
| `service(pos, [Text])` | weiße Pille, roter Rand | API, Dienst, Prozess |
| `database(pos, [Text])` | Zylinder | Datenbank, Speicher |
| `actor(pos, [Text])` | roter Kreis | Nutzer, Client |
| `external(pos, [Text])` | gestrichelter Kasten | Fremdsystem |
| `decision(pos, [Text])` | orange Raute | Entscheidung im Ablauf |
| `group(mitglieder, [Text], at: pos)` | gepunkteter Rahmen | Bereich, z. B. „Backend“ |

### Pfeile

| Befehl | Bedeutung |
|---|---|
| `flow(a, b, [Text])` | Aufruf / Datenfluss |
| `async-flow(a, b, [Text])` | asynchron (gestrichelt) |
| `both-ways(a, b, [Text])` | beide Richtungen |
| `link-line(a, b, [Text])` | Verbindung ohne Richtung |

Die Beschriftung ist optional. Weitere Optionen: `bend: 20deg` (Bogen), `side: right` (Beschriftung auf der anderen Seite).
`hs-diagram(spacing: (3cm, 2cm), text-size: 16pt, …)` ändert Abstand und Schriftgröße.

### Eigenes Diagramm anlegen

1. `diagrams/architecture.typ` kopieren, z. B. nach `diagrams/mein-diagramm.typ`
2. Inhalt und den Namen nach `#let` anpassen
3. In `main.typ` einbinden:

```typst
#import "diagrams/mein-diagramm.typ": mein-diagramm

#content-slide(title: [Architektur])[
  #align(center + horizon, mein-diagramm)
]
```

Für freie Zeichnungen und Diagramme mit Achsen eignet sich außerdem [CeTZ](https://typst.app/universe/package/cetz) (`#import "@preview/cetz:0.4.2"`).

---

## Diagramme für PowerPoint exportieren

Jede Datei in `diagrams/` lässt sich einzeln als Bild exportieren (transparenter Hintergrund).

**In VS Code:**

1. Die Diagrammdatei öffnen, z. B. `diagrams/architecture.typ`
2. `Strg+Shift+P` (macOS: `Cmd+Shift+P`) → **„Typst: Export the Opened File as Specified Format“**
3. **SVG** wählen (bleibt in jeder Größe scharf) – oder **PNG** für ältere PowerPoint-Versionen

Die Datei landet neben der Diagrammdatei, z. B. `diagrams/architecture.svg`.

**Im Terminal** (nur mit der optionalen Typst-CLI):

```bash
typst compile --root . diagrams/architecture.typ architecture.svg
typst compile --root . --ppi 300 diagrams/architecture.typ architecture.png
```

In PowerPoint: **Einfügen → Bilder → Dieses Gerät** → SVG auswählen.
Rechtsklick → **In Form konvertieren** zerlegt das SVG in bearbeitbare Formen (Texte werden dabei zu Formen).

---

## Präsentieren

**Direkt aus VS Code:** `Strg+Shift+P` → **„Typst Preview: Preview Opened File in Slide Mode“** – zeigt die Vorschau Folie für Folie, mit den Pfeiltasten weiterschalten.

**Mit dem PDF** im PDF-Betrachter:

| Programm | Präsentationsmodus |
|---|---|
| Papers / Evince (Linux) | `F5`, beenden mit `Esc` |
| Vorschau (macOS) | Darstellung → Diashow (`Cmd+Shift+F`) |
| [SumatraPDF](https://www.sumatrapdfreader.org) (Windows) | `F5` |
| Adobe Acrobat Reader (Windows/macOS) | `Strg+L` / `Cmd+L` |
| Firefox (alle Systeme) | PDF öffnen → Menü `»` → Präsentationsmodus |
| [pdfpc](https://pdfpc.github.io) (Linux/macOS) | `pdfpc main.pdf` – Referentenansicht mit nächster Folie und Timer |

**pdfpc installieren:** Linux `sudo apt install pdfpc`, macOS `brew install pdfpc`. Für Windows gibt es keine offizielle Version – dort bietet z. B. Adobe Reader im Vollbild oder SumatraPDF den Präsentationsmodus.

Tasten: `→` / Leertaste weiter, `←` zurück, `B` schwarzer Bildschirm.

---

## Design anpassen

Alle Designwerte stehen an genau einer Stelle:

| Was | Wo |
|---|---|
| Farben | `theme/colors.typ` – `palette` (Hausfarben), `colors` (Rollen wie `text`, `accent`, `footer`) |
| Schriftgrößen, Abstände | `theme/fonts.typ` – `font-size`, `font-spacing` |
| Positionen und Maße | `theme/layout.typ` – `slide`, `geometry.<layout>.<element>` |
| Logos und Bilder | `theme/assets.typ` – `logos`, `signet`, `backgrounds`, `images` |
| Standardtexte der Schlussfolie | `theme/slides/closing.typ` – `closing-texts` |

Farben im eigenen Inhalt verwenden:

```typst
#text(fill: palette.red)[rot]
#rect(fill: palette.orange.lighten(50%))
```

| Name | Farbe | Typ |
|---|---|---|
| `palette.red` | `#FF251B` | Primär |
| `palette.orange` | `#FF6900` | Primär |
| `palette.gray` | `#6F6259` | Primär (Textfarbe) |
| `palette.purple` | `#500778` | Sekundär |
| `palette.sand` | `#A79F88` | Sekundär |
| `palette.navy` | `#001F60` | Tertiär |
| `palette.yellow` | `#ECE83A` | Tertiär |

> Wichtig: Die Folie hat das Originalformat **33,867 × 19,05 cm**. Nicht auf `presentation-16-9` umstellen – sonst passen die Schriftgrößen der Vorlage nicht mehr.

---

## Module im Überblick

### `lib.typ`

| | |
|---|---|
| `hs-theme(lang:, title:, short-title:, subtitle:, author:, date:)` | Setup: Format, Schrift, Listen, Links, Metadaten |

### `components.typ` – Bausteine für eigene Layouts

| Funktion | Zweck |
|---|---|
| `place-at(box, body, alignment:)` | Inhalt in eine Box aus `layout.typ` setzen |
| `full-bleed(path)` | Bild als Folienhintergrund |
| `image-at(box, path)` | Bild füllt eine Box (zugeschnitten) |
| `title-text(body, size:, fill:)` | Titelstil (Bold, Versalien) |
| `subline-text(body, fill:)` | Sublinestil (Light, 24 pt) |
| `logo-mark(box, variant:)` | Logo `"white"` / `"red"` in Sprache aus `hs-theme` |
| `signet-mark(group)` | CO-Signet mit weißer Fläche |
| `footer-bar()` | heller Fußbalken |
| `slide-footer(date:, fill:, info:)` | Seitenzahl, Datum, Name/Titel |
| `footer-meta` | State mit `author`, `title`, `short-title`, `subtitle`, `date` |
| `hs-config` | State mit `lang` |
| `margin-from(box)` | Seitenränder aus einer Box berechnen |

### Eigenes Folienlayout bauen

```typst
#let my-slide(title: none, body) = page(
  margin: margin-from(geometry.content.body),
  background: { footer-bar(); signet-mark(geometry.content) },
  foreground: {
    place-at(geometry.content.title, alignment: left + horizon, title-text(title))
    slide-footer()
  },
  body,
)
```

---

## Quellen

- PowerPoint-Vorlagen der Hochschule Coburg (DE/EN), Stand 2022
- *HOW-TO Folienmaster HS Coburg* (14.10.2022) – Farben, Schrift, Layouts
