# Namaz Vakti 🕌

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![GNOME Shell](https://img.shields.io/badge/GNOME%20Shell-45%20--%2050-blue.svg)](gnome/)
[![KDE Plasma](https://img.shields.io/badge/KDE%20Plasma-6.0+-blue.svg)](kde/)
[![API: AlAdhan](https://img.shields.io/badge/API-AlAdhan-brightgreen.svg)](https://aladhan.com/prayer-times-api)

Modern, lightweight, and privacy-focused Islamic prayer time tracking integrations for Linux desktop environments.

Namaz Vakti provides native panel integrations for **GNOME Shell** and **KDE Plasma 6**, displaying the next prayer time and countdown directly on your system panel with offline support, precise calculations, and multilingual translations.

---

## Features

- 🕒 **System Panel Indicator:** Clean next-prayer indicator and remaining countdown (e.g. `Asr · 00:58` or `00:58`) with vertical panel support.
- 📋 **Interactive Popup Menu:** Full daily timetable with the active prayer highlighted, local date display, manual refresh, and quick access to settings.
- 💬 **Detailed Tooltips:** Hover over the indicator to view current location, target prayer, and exact remaining time.
- 🌍 **11 Supported Languages:** English, Turkish (Türkçe), Arabic (العربية), Bengali (বাংলা), Spanish (Español), French (Français), German (Deutsch), Russian (Русский), Persian (فارسی), Urdu (اردو), and Indonesian (Bahasa Indonesia) with instant switching.
- ⚙️ **Calculation Methods:** Multiple calculation authorities supported, including Diyanet (Turkey), Muslim World League (MWL), Umm al-Qura (Makkah), ISNA (North America), Egyptian Authority, Karachi, Tehran, Leva Institute (Qum), and Gulf Region.
- 🕌 **Juristic School:** Standard (Shafi'i, Maliki, Hanbali) or Hanafi school for Asr prayer calculation.
- ⏱️ **Minute Adjustments:** Fine-tune individual prayer times from -30 to +30 minutes to match local mosque timetables.
- 📍 **Flexible Location Modes:** Search by City & Country (with auto-completion) or specify custom Latitude & Longitude coordinates.
- 📴 **Offline Mode & Caching:** Automatically downloads and locally caches monthly prayer tables via the AlAdhan API, remaining fully functional offline.
- 🔔 **Desktop Notifications:** Audio/visual system notifications at prayer times or custom minutes prior to prayer.

---

## Desktop Implementations

Namaz Vakti is organized as a unified monorepo containing two native desktop implementations:

### GNOME Shell Extension

- **Supported Versions:** GNOME Shell 45, 46, 47, 48, 49, and 50
- **Technology:** Native JavaScript (GJS, ES Modules), Libsoup 3.0, AdwPreferencesWindow (libadwaita), GSettings
- **Documentation:** [GNOME Extension Guide](gnome/README.md)
- **Downloads:** Ready-to-install packages available under [GitHub Releases](https://github.com/alicontarli/namazvakti/releases).

### KDE Plasma 6 Applet (Plasmoid)

- **Supported Versions:** KDE Plasma 6.0+ (Qt 6)
- **Technology:** Native QML / QtQuick, Kirigami, PlasmaComponents3, KConfigXT, SQLite cache via `QtQuick.LocalStorage`
- **Documentation:** [KDE Plasma Applet Guide](kde/README.md)
- **Downloads:** Ready-to-install packages available under [GitHub Releases](https://github.com/alicontarli/namazvakti/releases).

---

## Installation

Ready-to-install packages are published on the [GitHub Releases](https://github.com/alicontarli/namazvakti/releases) page.

- For **GNOME Shell**, download the `namaz-vakti-gnome-*.zip` release archive or follow the local installation instructions in [gnome/README.md](gnome/README.md).
- For **KDE Plasma 6**, download the `namaz-vakti-kde-*.plasmoid` package or follow the local installation instructions in [kde/README.md](kde/README.md).

---

## Repository Structure

```text
namazvakti/
├── gnome/          # GNOME Shell extension implementation & documentation
│   ├── src/        # Core business logic (schedule, formatter, cache, locales)
│   ├── schemas/    # GSettings schemas
│   ├── po/         # Translation source files (gettext)
│   ├── scripts/    # Test and packaging scripts
│   └── README.md   # GNOME-specific documentation
├── kde/            # KDE Plasma 6 applet implementation & documentation
│   ├── package/    # Plasmoid source (QML components, JS modules, icons)
│   ├── scripts/    # Local install, test, and packaging scripts
│   ├── tests/      # QML test suite
│   └── README.md   # KDE-specific documentation
├── .github/        # GitHub Actions CI & release workflows
├── LICENSE         # MIT License
└── README.md       # Project landing page
```

---

## Development & Testing

Each platform implementation provides its own standalone test suite and packaging scripts:

- **GNOME Shell:** Run tests with `./gnome/scripts/test.sh` and build packages with `./gnome/scripts/package.sh`.
- **KDE Plasma:** Run tests with `./kde/scripts/test.sh` and build packages with `./kde/scripts/package.sh`.

See the platform-specific documentation ([GNOME Guide](gnome/README.md) | [KDE Guide](kde/README.md)) for prerequisites and detailed instructions.

---

## Releases & Versioning

Releases follow independent platform tags:

- GNOME tags: `gnome-vX.Y.Z` (e.g. `gnome-v1.0.0`)
- KDE tags: `kde-vX.Y.Z` (e.g. `kde-v1.0.0`)

Each release builds and publishes platform-specific distributables:
- GNOME: `namaz-vakti-gnome-X.Y.Z.zip`
- KDE: `namaz-vakti-kde-X.Y.Z.plasmoid`, `namaz-vakti-kde-X.Y.Z.zip`

---

## Contributing

Contributions, bug reports, and translation improvements are welcome! Please feel free to open an issue or submit a pull request on [GitHub](https://github.com/alicontarli/namazvakti).

---

## License

This project is licensed under the [MIT License](LICENSE).
