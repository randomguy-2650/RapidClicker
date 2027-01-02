<picture align="center">
    <img
        src="./assets/cover-image.png"
        alt=""
    />
</picture>

<h1 align="center">RapidClicker</h1>

<p align="center">
    <strong>RapidClicker</strong> is a high‐performance, lightweight autoclicker designed for Windows and macOS.
</p>

<details>
    <summary>🌐 Choose language</summary>
    <ul>
        <li><a href="./translations/de/README.md">🇩🇪 Deutsch</a></li>
    </ul>
</details>

## 📦 Installation

### Windows

#### With WinGet

You can install RapidClicker using [WinGet](https://learn.microsoft.com/en-us/windows/package-manager/winget) in PowerShell:

```powershell
winget install randomguy-2650.RapidClicker
```

Once installed, you can launch RapidClicker anytime by running `rapidclicker` in the Terminal or the Run dialog (<kbd>Windows</kbd> <kbd>R</kbd>).

#### Manual installation

Go to the [RapidClicker Releases page](https://github.com/randomguy-2650/RapidClicker/releases), scroll down to the **Assets** section and download the `.zip` file that matches your system architecture (x64 or ARM64).

Extract the contents to a folder of your choice and run the `RapidClicker.exe` file inside. If you get a SmartScreen warning, click **More info** and then click **Run anyway**.

This may not work if you use [Smart App Control](https://learn.microsoft.com/en-us/windows/apps/develop/smart-app-control/overview) or [AppLocker](https://learn.microsoft.com/en-us/windows/security/application-security/application-control/app-control-for-business/applocker/applocker-overview), have set enterprise settings or if your antivirus flagged the program (in this case, add the extracted folder to the antivirus’s allowlist).

_Please keep the included [`LICENSE.md`](./LICENSE.md) and [`THIRD-PARTY-NOTICES.md`](./THIRD-PARTY-NOTICES.md) files in the folder with the application._

### macOS

#### Using Homebrew

You can install RapidClicker using [Homebrew](https://brew.sh) in Terminal:

```bash
brew install --cask randomguy-2650/tap/rapidclicker
```

To simulate mouse clicks, grant RapidClicker permission to control your Mac in **System Settings > Privacy & Security**:

- **macOS 27.3 and later:** Open **System & App Protection Override**, click **+** at the bottom, pick **RapidClicker** under **Recently Requested**, click **Override System Protections**, then click **OK** on each item and **Allow System & App Protection Override** (RapidClicker will also guide you through these steps on first use).
- **macOS 27.0–27.2.1:** When prompted on first use, open **Device Control and Data Access** and enable **RapidClicker**.
- **macOS 26 and earlier:** When prompted on first use, open **Accessibility** and enable **RapidClicker**.

#### Manual installation

Go to the [RapidClicker Releases page](https://github.com/randomguy-2650/RapidClicker/releases), scroll down to the **Assets** section and download the `.dmg` file in the list (compatible with both Apple silicon and Intel).

Open the downloaded `.dmg` file and drag **RapidClicker** into your **Applications** folder.

Because RapidClicker is not notarised with an Apple Developer ID, macOS Gatekeeper may block it or report that the app is damaged on first launch. To allow it to open:

1. Try opening **RapidClicker** from your **Applications** folder and dismiss the warning dialog.
2. Open **System Settings > Privacy & Security**, scroll down to the **Security** section and click **Open Anyway** next to RapidClicker.

    Alternatively, you can remove the quarantine attribute directly in Terminal:

    ```bash
    xattr -cr /Applications/RapidClicker.app
    ```

To simulate mouse clicks, grant RapidClicker permission to control your Mac in **System Settings > Privacy & Security**:

- **macOS 27.3 and later:** Open **System & App Protection Override**, click **+** at the bottom, pick **RapidClicker** under **Recently Requested**, click **Override System Protections**, then click **OK** on each item and **Allow System & App Protection Override** (RapidClicker will also guide you through these steps on first use).
- **macOS 27.0–27.2.1:** When prompted on first use, open **Device Control and Data Access** and enable **RapidClicker**.
- **macOS 26 and earlier:** When prompted on first use, open **Accessibility** and enable **RapidClicker**.

## 💻 Supported operating systems

- Windows 10, version 1809 (Build 17763) or later
- Windows 11, version 21H2 (Build 22000) or later
- macOS 14 (Sonoma) or later

## 🖊️ Style guide

This project follows the [Placer Style Guide](https://github.com/placer-toolkit/placer-style-guide/?tab=readme-ov-file) for all project writing and formatting standards.

## 📄 Licence

This project is licensed under the [MIT License](./LICENSE.md).
Marketing assets are copyrighted and are not subject to the MIT License.

Dependencies are subject to their respective licences and may or may not use the MIT License used for this project.

---

© 2026–present randomguy-2650 and his contributors
