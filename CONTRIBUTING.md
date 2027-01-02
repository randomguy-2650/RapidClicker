# Contributing

<details>
    <summary>🌐 Choose language</summary>
    <ul>
        <li><a href="./translations/de/CONTRIBUTING.md">🇩🇪 Deutsch</a></li>
    </ul>
</details>

RapidClicker is an open‐source project, and we welcome contributions from everyone. Please check the guidelines below on how to report issues or submit code.

## 📡 Using the issue tracker

The [issue tracker](https://github.com/randomguy-2650/RapidClicker/issues) is for bug reports, accessibility issues, feature requests and pull requests exclusively. We want you to follow these guidelines when using the issue tracker.

- Please **do not** use the issue tracker for personal support requests. Use [Discussions](https://github.com/randomguy-2650/RapidClicker/discussions/categories/support) instead.
- Please **do not** derail, hijack or troll issues. Keep the discussion on topic and be respectful of others.
- Please **do not** post comments with **+1** or **👍**, as that will spam the comments section with irrelevant comments. Use [reactions](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments) instead.
- **Do** use the issue tracker for bug reports, accessibility issues, feature requests and pull requests.

Issues that do not follow these guidelines are subject to closure. There simply aren’t enough resources for maintainers and contributors to troubleshoot personal support requests.

### 🐛 Bug reports

A bug is a _demonstrable_ problem caused by code in RapidClicker. Bug reports are an important contribution to the quality of the project. When submitting a bug report, there are a few steps you can take to make sure your issues get attention quickly.

- Please **do not** paste in large blocks of irrelevant code.
- **Do** search for an existing issue before creating a new one.
- **Do** explain the bug clearly and concisely.
- **Do** provide additional information when necessary to replicate the bug.

### 💡 Feature requests

Feature requests can be added using [Discussions](https://github.com/randomguy-2650/RapidClicker/discussions/categories/ideas).

- **Do** search for an existing feature request before suggesting a new feature.
- **Do** use the voting buttons to vote for a feature.
- Also share substantial use cases and perspective that support new features if they haven’t already been mentioned.
- And as always, **never** bump, spam or ping contributors to prioritise your own feature.

### 🔀 Pull requests

- Please **do not** submit a PR if you don’t create a new branch for that feature. It will mess up the commit history for the next PR.
- **Do** make sure your PR clearly defines what you’re changing. Even if you feel your changes are obvious, please explain them so other contributors can more easily review your work. PRs without detailed descriptions are subject to closure pending more details.
- Also open your PR against the `main` branch.

The maintainer reserves the right to reject any PR that’s outside the scope of the project or doesn’t meet code quality standards.

## 🛠️ Build from source

### Windows

**Prerequisites:**

- Your computer must be running Windows 10 Build 17763, Windows 11 Build 22000 or later.
- Your computer must have Visual Studio 2022 or later installed (see step 2 if you don’t already have it).

Enable [Developer Mode](https://learn.microsoft.com/en-us/windows/advanced-settings/developer-mode) on your computer.

Download and install [Visual Studio 2026](https://visualstudio.microsoft.com/downloads) (the Community edition is sufficient).

Install the **WinUI application development** workload and check the latest Windows 11 SDK.

![Screenshot of the “Modify” window in the Visual Studio Installer](./assets/visual-studio-modify-window.png)

Install the [XAML Styler](https://marketplace.visualstudio.com/items?itemName=TeamXavalon.XAMLStyler) extension from the Visual Studio Marketplace.

Clone the RapidClicker repository with Git:

```bash
git clone https://github.com/randomguy-2650/RapidClicker.git
```

Open `windows/RapidClicker.slnx` in Visual Studio to build and run RapidClicker.

### macOS

**Prerequisites:**

- Your Mac must be running macOS 26.6 or later.
- Your Mac must have Xcode 27.0 or later installed.

Install Xcode from the [Mac App Store](https://apps.apple.com/app/xcode/id497799835) (or download it from the [Apple Developer website](https://developer.apple.com/xcode)).

Clone the RapidClicker repository with Git:

```bash
git clone https://github.com/randomguy-2650/RapidClicker.git
```

Open `macos/RapidClicker.xcodeproj` in Xcode, wait for Swift Package Manager to resolve dependencies and press <kbd aria-label="Command">⌘</kbd> <kbd>R</kbd> (or select **Product > Run**) to build and run RapidClicker.

> [!NOTE]
> To test global click simulation and global keyboard shortcuts in Debug builds, grant RapidClicker permission to control your Mac in **System Settings > Privacy & Security**:
>
> - **macOS 27.3 and later:** Open **System & App Protection Override**, click **+** at the bottom, pick **RapidClicker** under **Recently Requested**, click **Override System Protections**, then click **OK** on each item and **Allow System & App Protection Override** (RapidClicker will also guide you through these steps on first use).
> - **macOS 27.0–27.2.1:** When prompted on first use, open **Device Control and Data Access** and enable **RapidClicker**.
> - **macOS 26 and earlier:** When prompted on first use, open **Accessibility** and enable **RapidClicker**.

## 📖 Documentation

Maintaining good documentation can be a painstaking task, but poor documentation leads to frustration and makes the project less appealing to users. Fortunately, writing documentation for RapidClicker is fast and easy!

If you need help with documentation, feel free to reach out in the [Discussions](https://github.com/randomguy-2650/RapidClicker/discussions/categories/support).

### GitHub Flavored Markdown

GitHub renders Markdown according to the [GFM spec](https://github.github.com/gfm). You can use any Markdown feature available in the GFM spec, although we don’t recommend complex ones that don’t render properly in other Markdown renderers.

## 🌐 Localisation

We currently support three locales in RapidClicker:

<!-- Sort the list by language code alphabetically rather than by language name in the language this guide is written in. -->

- German (de)
- English (en)
    - English (United Kingdom) (en-GB, _Windows only_)

If you want to help us with translating RapidClicker into German, check out the [German version of the Placer Style Guide](https://github.com/placer-toolkit/placer-style-guide/blob/2.x/translations/de/README.de.md).

If you want to translate RapidClicker into a not yet supported locale, please create a discussion first about the planning of the style guide on the [Placer Style Guide repository](https://github.com/placer-toolkit/placer-style-guide/discussions/categories/ideas).

## ♿ Accessibility

RapidClicker is built with accessibility in mind. Building user interfaces that are fully accessible to users with varying capabilities across a multitude of circumstances is a daunting challenge. Often, the solution to an accessibility problem is not written in black and white and therefore, we may not get it right the first time around. There are, however, guidelines we can follow in our effort to make RapidClicker an accessible app.

We take this commitment seriously, so please ensure your contributions have this goal in mind. If you need help with anything accessibility‐related, please reach out to the community for assistance. If you discover an accessibility concern within RapidClicker, please file an accessibility issue on the [issue tracker](https://github.com/randomguy-2650/RapidClicker/issues/new?template=accessibility.yaml).

It’s important to remember that, although accessibility starts with basic UI elements, it doesn’t end with them. It’s everyone’s responsibility to encourage best practices and ensure we’re providing an optimal experience for all of our users.

---

© 2026–present randomguy-2650 and his contributors
