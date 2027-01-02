# Mitwirken

<details>
    <summary>🌐 Sprache auswählen</summary>
    <ul>
        <li><a href="../../CONTRIBUTING.md">🇬🇧 English</a></li>
    </ul>
</details>

RapidClicker ist ein Open‐Source‐Projekt und wir freuen uns über Beiträge von allen. Beachte bitte die folgenden Richtlinien zum Melden von Problemen oder Einreichen von Code.

## 📡 Den Issue‐Tracker verwenden

Der [Issue‐Tracker](https://github.com/randomguy-2650/RapidClicker/issues) ist ausschließlich für Bug‐Reports, Barrierefreiheitsprobleme, Feature‐Requests und Pull‐Requests gedacht. Wir möchten, dass du dich bei der Nutzung des Issue‐Trackers an diese Richtlinien hältst.

- Nutze bitte den Issue‐Tracker **nicht** für persönliche Support‐Anfragen. Verwende stattdessen die [Discussions](https://github.com/randomguy-2650/RapidClicker/discussions/categories/support).
- Lenke bitte Issues **nicht** ab, kapere sie nicht und trolle nicht. Bleib beim Thema und respektiere andere.
- Poste bitte **keine Kommentare** mit **+1** oder **👍**, da dies den Kommentarbereich mit irrelevanten Kommentaren zuspammt. Verwende stattdessen [Reactions](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments).
- **Verwende** den Issue‐Tracker für Bug‐Reports, Barrierefreiheitsprobleme, Feature‐Requests und Pull‐Requests.

Issues, die diesen Richtlinien nicht entsprechen, können geschlossen werden. Es fehlen schlichtweg die Ressourcen für Maintainer und Mitwirkende, um persönliche Support‐Anfragen zu bearbeiten.

### 🐛 Bug‐Reports

Ein Bug ist ein _nachweisbares_ Problem, das durch Code in RapidClicker verursacht wurde. Bug‐Reports sind ein wichtiger Beitrag zur Qualität des Projekts. Beim Einreichen eines Bug‐Reports kannst du einige Schritte befolgen, damit deine Issues schnell Aufmerksamkeit erhalten.

- Füge bitte **keine** großen Blöcke irrelevanten Codes ein.
- **Suche** nach einem bestehenden Issue, bevor du ein neues erstellst.
- **Erkläre** den Bug klar und präzise.
- **Stelle** zusätzliche Informationen bereit, wenn diese zur Reproduktion des Bugs erforderlich sind.

### 💡 Feature‐Requests

Feature‐Requests können über die [Discussions](https://github.com/randomguy-2650/RapidClicker/discussions/categories/ideas) hinzugefügt werden.

- **Suche** nach einem bestehenden Feature‐Request, bevor du ein neues Feature vorschlägst.
- **Nutze** die Abstimmungsbuttons, um für ein Feature zu stimmen.
- Teile außerdem aussagekräftige Anwendungsfälle und Perspektiven, die neue Features unterstützen, sofern diese nicht bereits erwähnt wurden.
- Und wie immer: **Dränge, spamme oder pinge niemals** Mitwirkende an, um dein eigenes Feature zu priorisieren.

### 🔀 Pull‐Requests

- Reich bitte **keinen** PR ein, wenn du dafür keinen neuen Branch erstellt hast. Das bringt den Commit‐Verlauf für den nächsten PR durcheinander.
- **Stelle sicher**, dass dein PR klar definiert, was du änderst. Selbst wenn du der Meinung bist, dass deine Änderungen offensichtlich sind, erkläre sie bitte, damit andere Mitwirkende deine Arbeit leichter überprüfen können. PRs ohne detaillierte Beschreibungen können bis zur Bereitstellung weiterer Details geschlossen werden.
- Erstelle deinen PR außerdem gegen den `main`‐Branch.

Der Maintainer behält sich das Recht vor, jeden PR abzulehnen, der außerhalb des Projektumfangs liegt oder die Code‐Qualitätsstandards nicht erfüllt.

## 🛠️ Aus dem Quellcode bauen

### Windows

**Voraussetzungen:**

- Auf deinem Computer muss Windows 10 Build 17763, Windows 11 Build 22000 oder neuer installiert sein.
- Auf deinem Computer muss Visual Studio 2022 oder neuer installiert sein (siehe Schritt 2, wenn du das noch nicht installiert hast).

Aktiviere den [Entwicklermodus](https://learn.microsoft.com/de-de/windows/advanced-settings/developer-mode) auf deinem Computer.

Lade [Visual Studio 2026](https://visualstudio.microsoft.com/downloads) herunter und installiere es (die Community‐Edition reicht aus).

Installiere die **WinUI application development**‐Workload und kreuze das neueste Windows 11 SDK an.

![Screenshot des „Ändern“‐Fensters im Visual Studio Installer](../../assets/visual-studio-modify-window.png)

Installiere die [XAML Styler](https://marketplace.visualstudio.com/items?itemName=TeamXavalon.XAMLStyler)‐Erweiterung aus dem Visual Studio Marketplace.

Klone das RapidClicker‐Repository mit Git:

```bash
git clone https://github.com/randomguy-2650/RapidClicker.git
```

Öffne `windows/RapidClicker.slnx` in Visual Studio, um RapidClicker zu bauen und auszuführen.

### macOS

**Voraussetzungen:**

- Auf deinem Mac muss macOS 26.6 oder neuer installiert sein.
- Auf deinem Mac muss Xcode 27.0 oder neuer installiert sein.

Installiere Xcode aus dem [Mac App Store](https://apps.apple.com/de/app/xcode/id497799835) (oder lade es von der [Apple Developer‐Website](https://developer.apple.com/xcode) herunter).

Klone das RapidClicker‐Repository mit Git:

```bash
git clone https://github.com/randomguy-2650/RapidClicker.git
```

Öffne `macos/RapidClicker.xcodeproj` in Xcode, warte, bis der Swift Package Manager die Abhängigkeiten aufgelöst hat und drücke <kbd aria-label="Befehlstaste">⌘</kbd> <kbd>R</kbd> (oder wähle **Produkt > Ausführen**), um RapidClicker zu bauen und auszuführen.

> [!NOTE]
> Um globale Klicksimulation und globale Tastaturkurzbefehle in Debug‐Builds zu testen, erteile RapidClicker unter **Systemeinstellungen > Datenschutz & Sicherheit** die Berechtigung, deinen Mac zu steuern:
>
> - **macOS 27.3 und neuer:** Öffne **Umgehen von Schutzfunktionen für System und Apps**, klicke unten auf **+**, wähle **RapidClicker** unter **Kürzlich aufgefordert**, klicke auf **Schutzfunktionen des Systems umgehen**, bestätige alle Punkte mit **OK** und klicke auf **Umgehen der Schutzfunktionen für System und Apps erlauben** (RapidClicker führt dich bei der ersten Verwendung ebenfalls durch diese Schritte).
> - **macOS 27.0–27.2.1:** Öffne bei der entsprechenden Aufforderung bei der ersten Verwendung **Gerätesteuerung und Datenzugriff** und aktiviere **RapidClicker**.
> - **macOS 26 und älter:** Öffne bei der entsprechenden Aufforderung bei der ersten Verwendung **Bedienungshilfen** und aktiviere **RapidClicker**.

## 📖 Dokumentation

Gute Dokumentation zu pflegen kann eine mühsame Aufgabe sein, aber mangelhafte Dokumentation führt zu Frustration und macht das Projekt für Nutzer:innen weniger attraktiv. Glücklicherweise ist das Schreiben von Dokumentation für RapidClicker schnell und einfach!

Wenn du Hilfe bei der Dokumentation benötigst, wende dich gerne in den [Discussions](https://github.com/randomguy-2650/RapidClicker/discussions/categories/support) an uns.

### GitHub Flavored Markdown

GitHub rendert Markdown gemäß der [GFM‐Spezifikation](https://github.github.com/gfm). Du kannst jedes in der GFM‐Spezifikation verfügbare Markdown‐Feature verwenden – wir empfehlen jedoch keine komplexen Features, die in anderen Markdown‐Renderern nicht korrekt dargestellt werden.

## 🌐 Lokalisierung

Wir unterstützen derzeit drei Locales in RapidClicker:

<!-- Sort the list by language code alphabetically rather than by language name in the language this guide is written in. -->

- Deutsch (de)
- Englisch (en)
    - Englisch (Vereinigtes Königreich) (en-GB, _nur auf Windows_)

Wenn du uns dabei helfen möchtest, RapidClicker ins Deutsche zu übersetzen, wirf einen Blick auf die [deutsche Version des Placer Style Guides](https://github.com/placer-toolkit/placer-style-guide/blob/2.x/translations/de/README.de.md).

Wenn du RapidClicker in eine noch nicht unterstützte Locale übersetzen möchtest, erstelle bitte zuerst eine Diskussion zur Planung des Styleguides im [Repository des Placer Style Guides](https://github.com/placer-toolkit/placer-style-guide/discussions/categories/ideas).

## ♿ Barrierefreiheit

RapidClicker wurde mit Blick auf Barrierefreiheit entwickelt. Benutzeroberflächen zu erstellen, die für Nutzer:innen mit unterschiedlichen Fähigkeiten unter einer Vielzahl von Umständen vollständig zugänglich sind, ist eine gewaltige Herausforderung. Oft ist die Lösung für ein Barrierefreiheitsproblem nicht schwarz auf weiß niedergeschrieben, weshalb wir es beim ersten Mal vielleicht nicht ganz richtig machen. Es gibt jedoch Richtlinien, die wir befolgen können, um RapidClicker zu einer barrierefreien App zu machen.

Wir nehmen diese Verpflichtung ernst, also stelle bitte sicher, dass deine Beiträge dieses Ziel verfolgen. Wenn du Hilfe zu Themen rund um die Barrierefreiheit benötigst, wende dich bitte an die Community. Wenn du ein Anliegen bezüglich der Barrierefreiheit in RapidClicker entdeckst, erstelle bitte ein Barrierefreiheit‐Issue im [Issue‐Tracker](https://github.com/randomguy-2650/RapidClicker/issues/new?template=accessibility.yaml).

Es ist wichtig sich daran zu erinnern, dass Barrierefreiheit zwar bei grundlegenden UI‐Elementen beginnt, dort aber nicht aufhört. Es liegt in der Verantwortung aller, bewährte Verfahren zu fördern und sicherzustellen, dass wir allen unseren Nutzer:innen eine optimale Erfahrung bieten.

---

© 2026–heute randomguy-2650 und Mitwirkende
