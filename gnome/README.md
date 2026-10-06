# Namaz Vakti GNOME Extension

A lightweight, modern GNOME Shell extension that displays the next Islamic prayer time and its countdown directly in the status area of the top panel.

Developed using modern GNOME Shell ES Modules (ESM) architecture with native `gjs` bindings, `libsoup 3.0` for network API requests, and `libadwaita` for preferences.

---

## Features

- **Top Panel Indicator:** Displays the next prayer name and countdown cleanly (e.g. `Asr · 00:58` or `00:58`).
- **Comprehensive Tooltip:** Hovering over the indicator reveals details about the current location, target prayer, and remaining time.
- **Interactive Dropdown Menu:** Displays daily prayer timetable (with active prayer highlighted), location details, manual refresh, and settings shortcut.
- **Multilingual Support (11 Languages):** Fully translated out of the box in 11 languages:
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
- **Dynamic Language Overrides:** Change the extension language inside the settings dialog with instant redraw, independent of system locale.
- **Offline Mode & Cache:** Automatically caches monthly calendars from the AlAdhan API to local storage. Remains fully operational offline.
- **Manual Minute Adjustments:** Adjust calculation times by -30 to +30 minutes per prayer to match local mosque timetables.
- **Customizable Preferences:** Configurable location options (City & Country search or coordinates), calculation methods, Asr jurisprudence schools (Standard / Hanafi), notification triggers, and panel display formats.

---

## Requirements

- **GNOME Shell:** `45`, `46`, `47`, `48`, `49`, or `50`
- `gjs` (GNOME JavaScript bindings)
- `glib2` (`glib-compile-schemas`)
- `gettext` (`msgfmt`, required for compiling translations)

---

## Installation

### Via GitHub Releases (Recommended)

1. Download the latest `namaz-vakti-gnome-<version>.zip` from [GitHub Releases](https://github.com/alicontarli/namazvakti/releases).
2. Install via Extension Manager or GNOME Extensions tool:
   ```bash
   gnome-extensions install namaz-vakti-gnome-<version>.zip
   ```
3. Restart GNOME Shell (log out and log in under Wayland, or press `Alt+F2`, `r`, `Enter` under X11).
4. Enable the extension:
   ```bash
   gnome-extensions enable namaz-vakti-gnome@local
   ```

### Manual Installation from Source

1. Clone the repository and navigate to the `gnome/` directory:
   ```bash
   cd gnome
   ```

2. Compile translation catalog files:
   ```bash
   ./compile_translations.sh
   ```

3. Compile the GSettings schema:
   ```bash
   glib-compile-schemas schemas/
   ```

4. Copy the extension files to the local user extensions directory:
   ```bash
   mkdir -p ~/.local/share/gnome-shell/extensions/namaz-vakti-gnome@local
   cp -r extension.js prefs.js metadata.json stylesheet.css schemas src locale ~/.local/share/gnome-shell/extensions/namaz-vakti-gnome@local/
   ```

5. Restart GNOME Shell:
   - **Wayland:** Log out and log back in.
   - **X11:** Press `Alt+F2`, type `r`, and press `Enter`.

6. Enable the extension:
   ```bash
   gnome-extensions enable namaz-vakti-gnome@local
   ```

---

## Preferences

Open the configuration window via the terminal:
```bash
gnome-extensions prefs namaz-vakti-gnome@local
```
Or open the settings dialog from the extension dropdown menu or the GNOME Extensions / Extension Manager application.

### Available Settings

1. **Language:** Select system language or override with any of the 10 other supported languages.
2. **Location:** Choose between *City & Country* search or manual *Latitude & Longitude* coordinates. Use the *Verify Location* button to test connectivity.
3. **Calculation Method:** Select from recognized calculation authorities (Diyanet, Muslim World League, Umm al-Qura, ISNA, etc.) and Asr school (Standard or Hanafi).
4. **Minute Adjustments:** Fine-tune individual prayer times by -30 to +30 minutes.
5. **Appearance:** Customize panel layout, toggle Imsak / Sunrise display, 24-hour format, and countdown style.
6. **Notifications:** Toggle notifications at prayer time or set reminder notifications up to 60 minutes in advance.

---

## Development & Testing

### Translations

Compile `.po` files under `po/` to `.mo` binaries under `locale/`:
```bash
./compile_translations.sh
```

### Running Tests

Execute the unit test suite covering prayer scheduling, formatters, and localization:
```bash
./scripts/test.sh
```
*Note: The test runner executes with `gjs` if available, or falls back to `node`.*

### Packaging

Build the distributable `.zip` archive:
```bash
./scripts/package.sh
```
The output archive is created at `dist/namaz-vakti-gnome-<version>.zip`.

---

## Troubleshooting & Logs

To inspect runtime debug logs from the extension:
```bash
journalctl -f -o cat /usr/bin/gnome-shell | grep -i namaz
```

---

## License

This project is licensed under the [MIT License](../LICENSE).
