# Namaz Vakti KDE Plasma Applet

A lightweight, modern KDE Plasma 6 plasmoid (panel applet) that displays the next Islamic prayer time and its countdown directly in the system status area.

Rebuilt natively for the KDE Plasma 6 ecosystem using QML, QtQuick, Kirigami, PlasmaComponents3, and SQLite (`QtQuick.LocalStorage`).

---

## Features

- **Panel Indicator:** Clean display of the next prayer name and remaining time (e.g. `Asr · 00:58` or `00:58`). Automatically adapts to horizontal and vertical panels without clipping.
- **Comprehensive Tooltip:** Hovering over the indicator reveals details about the current location, target prayer, and formatted countdown.
- **Interactive Popup Menu:** Displays the full daily prayer timetable (with active prayer highlighted), local Gregorian and Hijri dates, manual refresh, and settings shortcut.
- **Multilingual Support (11 Languages):** Fully translated with instant runtime switching (no plasmashell restart required):
  - English (default fallback)
  - Turkish (Türkçe)
  - Arabic (العربية)
  - Bengali (বাংলা)
  - Spanish (Español)
  - French (Français)
  - German (Deutsch)
  - Russian (Русский)
  - Persian (فارسی)
  - Urdu (اردو)
  - Indonesian (Bahasa Indonesia)
- **Offline Mode & SQLite Caching:** Automatically downloads monthly prayer tables from the AlAdhan API and caches them in local SQLite storage (`QtQuick.LocalStorage`). Operates seamlessly offline.
- **Minute Adjustments:** Fine-tune individual prayer times from -30 to +30 minutes to match local mosque timetables.
- **Customizable Preferences:** Configurable location options (instant search with auto-completion or coordinates), calculation authorities, juristic schools (Standard / Hanafi), notification triggers, and panel display formats.

---

## Requirements

- **KDE Plasma:** 6.0 or higher
- **Qt:** 6.x
- `kpackagetool6` (for installation and updates)

---

## Installation

### Via GitHub Releases (Recommended)

1. Download the latest `namaz-vakti-kde-<version>.plasmoid` from [GitHub Releases](https://github.com/alicontarli/namazvakti/releases).
2. Install using `kpackagetool6`:
   ```bash
   kpackagetool6 --type Plasma/Applet --install namaz-vakti-kde-<version>.plasmoid
   ```
   *(To upgrade an existing installation, replace `--install` with `--upgrade`).*
3. Add the widget to your panel:
   - Right-click on your Plasma panel.
   - Select **Add Widgets...**
   - Search for **Namaz Vakti KDE** and drag it onto your panel.

### Manual Installation from Source

1. Clone the repository and navigate to the `kde/` directory:
   ```bash
   cd kde
   ```

2. Run the local installation script:
   ```bash
   ./scripts/install-local.sh
   ```
   *This script validates files, installs or upgrades the plasmoid via `kpackagetool6`, and registers the applet icon in your user icon theme.*

3. Add the widget to your panel via **Add Widgets...**.

### Uninstallation

To remove the applet:
```bash
./scripts/uninstall-local.sh
```

---

## Configuration & Preferences

Right-click the panel widget and choose **Configure Namaz Vakti KDE...**:

1. **Location:** Choose between *City & Country* search (with auto-completion) or *Geographic Coordinates*. Test connectivity with the *Verify Location and Refresh* button.
2. **Calculation:** Select calculation authority (Diyanet, Muslim World League, Umm al-Qura, ISNA, etc.), juristic school (Standard / Hanafi), and per-prayer minute adjustments (-30 to +30 min).
3. **Appearance:** Select display format (*Prayer name + remaining time* or *Remaining time only*), toggle 24-hour clock, tooltip, and notification alerts.
4. **Language:** Select interface language with instant live update.

---

## Development & Testing

### Running Tests

Execute the QML test suite covering time parsing, date boundaries, timezone math, translations, and caching:
```bash
./scripts/test.sh
```
*Requires `qmltestrunner` (part of Qt 6 Declarative).*

### Packaging

Build the distributable `.plasmoid` and `.zip` archives:
```bash
./scripts/package.sh
```
Generated artifacts are created in the `dist/` directory:
- `dist/namaz-vakti-kde-<version>.plasmoid`
- `dist/namaz-vakti-kde-<version>.zip`

---

## Troubleshooting & Logs

To inspect runtime logs and debug messages from the applet:
```bash
journalctl --user -f | grep -i NamazVaktiKDE
```

---

## License

This project is licensed under the [MIT License](../LICENSE).
