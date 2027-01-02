<picture align="center">
    <img
        src="../../assets/cover-image-de.png"
        alt=""
    />
</picture>

<h1 align="center">RapidClicker</h1>

<p align="center">
    <strong>RapidClicker</strong> ist ein leistungsstarker,
    leichtgewichtiger Autoklicker für Windows und macOS.
</p>

<details>
    <summary>🌐 Sprache auswählen</summary>
    <ul>
        <li><a href="../../README.md">🇬🇧 English</a></li>
    </ul>
</details>

## 📦 Installation

### Windows

#### Mit WinGet installieren

Du kannst RapidClicker mit [WinGet](https://learn.microsoft.com/de-de/windows/package-manager/winget) in PowerShell installieren:

```powershell
winget install randomguy-2650.RapidClicker
```

Nach der Installation kannst du RapidClicker jederzeit starten, indem du `rapidclicker` im Terminal oder im Dialog **Ausführen** (<kbd>Windows</kbd> <kbd>R</kbd>) ausführst.

#### Manuell installieren

Gehe zur [RapidClicker Releases‐Seite](https://github.com/randomguy-2650/RapidClicker/releases), scrolle nach unten zum Abschnitt **Assets** und lade die `.zip`‐Datei herunter, die zu deiner Systemarchitektur passt (x64 oder ARM64).

Entpacke den Inhalt in einen Ordner deiner Wahl und starte die darin enthaltene `RapidClicker.exe`. Wenn du eine SmartScreen‐Warnung erhältst, klicke auf **Weitere Informationen** und dann auf **Trotzdem ausführen**.

Dies funktioniert möglicherweise nicht, wenn du [Smart App Control](https://learn.microsoft.com/de-de/windows/apps/develop/smart-app-control/overview) oder [AppLocker](https://learn.microsoft.com/de-de/windows/security/application-security/application-control/app-control-for-business/applocker/applocker-overview) verwendest, strenge Unternehmenseinstellungen vorgenommen hast oder dein Antivirenprogramm das Programm blockiert (füge in diesem Fall den entpackten Ordner zur Allowlist deines Antivirenprogramms hinzu).

_Bewahre bitte die mitgelieferten [`LICENSE.md`](../../LICENSE.md)‐ und [`THIRD-PARTY-NOTICES.md`](../../THIRD-PARTY-NOTICES.md)‐Dateien im selben Ordner wie die Anwendung auf._

### macOS

#### Mit Homebrew installieren

Du kannst RapidClicker mit [Homebrew](https://brew.sh/de) im Terminal installieren:

```bash
brew install --cask randomguy-2650/tap/rapidclicker
```

Um Mausklicks zu simulieren, erteile RapidClicker unter **Systemeinstellungen > Datenschutz & Sicherheit** die Berechtigung, deinen Mac zu steuern:

- **macOS 27.3 und neuer:** Öffne **Umgehen von Schutzfunktionen für System und Apps**, klicke unten auf **+**, wähle **RapidClicker** unter **Kürzlich aufgefordert**, klicke auf **Schutzfunktionen des Systems umgehen**, bestätige alle Punkte mit **OK** und klicke auf **Umgehen der Schutzfunktionen für System und Apps erlauben** (RapidClicker führt dich bei der ersten Verwendung ebenfalls durch diese Schritte).
- **macOS 27.0–27.2.1:** Öffne bei der entsprechenden Aufforderung bei der ersten Verwendung **Gerätesteuerung und Datenzugriff** und aktiviere **RapidClicker**.
- **macOS 26 und älter:** Öffne bei der entsprechenden Aufforderung bei der ersten Verwendung **Bedienungshilfen** und aktiviere **RapidClicker**.

#### Manuell installieren

Gehe zur [RapidClicker Releases‐Seite](https://github.com/randomguy-2650/RapidClicker/releases), scrolle nach unten zum Abschnitt **Assets** und lade die `.dmg`‐Datei aus der Liste herunter (kompatibel mit Apple Silicon und Intel).

Öffne die heruntergeladene `.dmg`‐Datei und ziehe **RapidClicker** in deinen Ordner **Programme**.

Da RapidClicker nicht mit einer Apple‐Entwickler‐ID notarisiert ist, blockiert macOS Gatekeeper die App beim ersten Start möglicherweise oder meldet, dass sie beschädigt ist. So erlaubst du das Öffnen:

1. Versuche, **RapidClicker** aus deinem Ordner **Programme** zu öffnen und schließe das Warnfenster.
2. Öffne **Systemeinstellungen > Datenschutz & Sicherheit**, scrolle nach unten zum Abschnitt **Sicherheit** und klicke neben RapidClicker auf **Dennoch öffnen**.

    Alternativ kannst du das Quarantäne‐Attribut direkt im Terminal entfernen:

    ```bash
    xattr -cr /Applications/RapidClicker.app
    ```

Um Mausklicks zu simulieren, erteile RapidClicker unter **Systemeinstellungen > Datenschutz & Sicherheit** die Berechtigung, deinen Mac zu steuern:

- **macOS 27.3 und neuer:** Öffne **Umgehen von Schutzfunktionen für System und Apps**, klicke unten auf **+**, wähle **RapidClicker** unter **Kürzlich aufgefordert**, klicke auf **Schutzfunktionen des Systems umgehen**, bestätige alle Punkte mit **OK** und klicke auf **Umgehen der Schutzfunktionen für System und Apps erlauben** (RapidClicker führt dich bei der ersten Verwendung ebenfalls durch diese Schritte).
- **macOS 27.0–27.2.1:** Öffne bei der entsprechenden Aufforderung bei der ersten Verwendung **Gerätesteuerung und Datenzugriff** und aktiviere **RapidClicker**.
- **macOS 26 und älter:** Öffne bei der entsprechenden Aufforderung bei der ersten Verwendung **Bedienungshilfen** und aktiviere **RapidClicker**.

## 💻 Unterstützte Betriebssysteme

- Windows 10, Version 1809 (Build 17763) oder neuer
- Windows 11, Version 21H2 (Build 22000) oder neuer
- macOS 14 (Sonoma) oder neuer

## 🖊️ Styleguide

Dieses Projekt folgt dem [Placer Style Guide](https://github.com/placer-toolkit/placer-style-guide/blob/2.x/translations/de/README.de.md) für sämtliche Schreib‐ und Formatierungsstandards des Projekts.

## 📄 Lizenz

Dieses Projekt ist unter der [MIT‐Lizenz](../../LICENSE.md) lizenziert. Marketing‐Assets sind urheberrechtlich geschützt und fallen nicht unter die MIT‐Lizenz.

Abhängigkeiten unterliegen ihren jeweiligen Lizenzen und verwenden möglicherweise nicht die für dieses Projekt verwendete MIT‐Lizenz.

---

© 2026–heute randomguy-2650 und Mitwirkende
