# Namaz Vakti 🕌

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![GNOME Shell](https://img.shields.io/badge/GNOME%20Shell-45%20--%2050-blue.svg)](https://extensions.gnome.org/)
[![KDE Plasma](https://img.shields.io/badge/KDE%20Plasma-6.0+-blue.svg)](https://kde.org/plasma-desktop/)
[![API](https://img.shields.io/badge/API-AlAdhan-brightgreen.svg)](https://aladhan.com/prayer-times-api)

Linux masaüstü ortamları (**GNOME Shell** ve **KDE Plasma 6**) için modern, hafif ve gizlilik odaklı namaz vakti takip uygulamaları ve eklentileri.

Modern, lightweight, and privacy-friendly Islamic prayer time tracking extensions and applets for Linux desktop environments (**GNOME Shell** and **KDE Plasma 6**).

---

## 📌 İçindekiler / Table of Contents

- [Genel Bakış / Overview](#genel-bakış--overview)
- [Özellikler / Features](#özellikler--features)
- [Depo Mimarisi ve Dallar / Repository Structure & Branches](#depo-mimarisi-ve-dallar--repository-structure--branches)
- [Kurulum Kılavuzları / Installation Guides](#kurulum-kılavuzları--installation-guides)
  - [GNOME Shell Eklentisi / GNOME Extension](#1-gnome-shell-eklentisi--gnome-extension)
  - [KDE Plasma 6 Eklentisi / KDE Plasma Applet](#2-kde-plasma-6-uygulamacığı-plasmoid--kde-plasma-applet)
- [Geliştirme ve Test / Development & Testing](#geliştirme-ve-test--development--testing)
- [Yedek Repolar / Standalone Backups](#yedek-repolar--standalone-backups)
- [Lisans / License](#lisans--license)

---

## 📖 Genel Bakış / Overview

**Namaz Vakti**, Linux kullanıcılarının vakitleri sistem panelinden doğrudan takip edebilmesi için geliştirilmiştir. Hem **GNOME Shell** (JavaScript / GJS) hem de **KDE Plasma 6** (QML / QtQuick / C++ ekosistemi) için yerel (native) olarak optimize edilmiş iki bağımsız eklenti içerir.

**Namaz Vakti** brings native, lightweight prayer time tracking directly to your Linux panel. It provides two fully native implementations: one for **GNOME Shell** (JavaScript / GJS) and one for **KDE Plasma 6** (QML / QtQuick).

---

## ✨ Özellikler / Features

- 🕒 **Panel Göstergesi (Panel Indicator):** Bir sonraki vakti ve kalan süreyi temiz bir formatta gösterir (ör. `İkindi · 00:58` veya `00:58`). Dikey panellerde taşmayı önleyen otomatik çok satırlı düzen.
- 📋 **Etkileşimli Açılır Menü (Interactive Popup):** Günün tüm vakitlerini içeren liste; mevcut vakit özel renk ve ikonla vurgulanır.
- 💬 **Kapsamlı İpucu (Detailed Tooltip):** Fareyle üzerine gelindiğinde konum, hedef vakit ve kalan süreyi detaylı gösterir.
- 🌍 **11 Dil Desteği (Multilingual Support):** Sistem dilini otomatik algılar veya anında ayarlanabilir:
  - Türkçe (Türkçe)
  - English (Default)
  - العربية (Arabic)
  - বাংলা (Bengali)
  - Español (Spanish)
  - Français (French)
  - Deutsch (German)
  - Русский (Russian)
  - فارسی (Persian)
  - اردو (Urdu)
  - Bahasa Indonesia (Indonesian)
- ⚙️ **Gelişmiş Hesaplama Yöntemleri (Calculation Methods):**
  - Diyanet İşleri Başkanlığı (Türkiye)
  - Muslim World League (MWL)
  - Umm al-Qura (Makkah)
  - Islamic Society of North America (ISNA)
  - Egyptian General Authority of Survey
  - University of Islamic Sciences, Karachi
  - Institute of Geophysics, University of Tehran
  - Shia Ithna-Ashari, Leva Institute, Qum
  - Gulf Region
- 🕌 **İkindi Vakti Mezhep Seçimi (Juristic School):** Standart (Şafii, Maliki, Hanbeli) veya Hanefi.
- ⏱️ **Dakika İnce Ayarı (Minute Adjustments):** Yerel cami imsakiyeleriyle tam uyum için vakit başına -30 ila +30 dakika manuel düzeltme imkanı.
- 📍 **Konum Seçenekleri (Location Options):** Şehir & Ülke araması (otomatik tamamlama ile) veya Enlem & Boylam koordinatları.
- 📴 **Çevrimdışı Çalışma & Önbellek (Offline Mode & Cache):** Aylık takvimi AlAdhan API'den indirip yerel olarak saklar; internet kesintisinde kesintisiz çalışır.
- 🔔 **Masaüstü Bildirimleri (Desktop Notifications):** Vakit girdiğinde veya belirlenen dakika öncesinde sesli/görsel masaüstü bildirimi.

---

## 🗂️ Depo Mimarisi ve Dallar / Repository Structure & Branches

Bu repo, her iki masaüstü ortamının kaynak kodlarını düzenli ve modüler bir monorepo yapısında bir araya getirir:

```
namazvakti/
├── gnome/                   # GNOME Shell Eklentisi kaynak kodları
│   ├── extension.js         # Ana GNOME Shell eklenti mantığı
│   ├── prefs.js             # Ayarlar arayüzü (AdwPreferencesWindow)
│   ├── metadata.json        # GNOME eklenti meta verileri
│   ├── schemas/             # GSettings şemaları
│   ├── src/                 # Yardımcı modüller (hesaplama, önbellek, dil)
│   ├── po/ & locale/        # Çeviri kaynakları ve derlenmiş kataloglar
│   ├── compile_translations.sh # Çeviri derleme betiği
│   └── tests/               # Birim testleri
│
├── kde/                     # KDE Plasma 6 Uygulamacığı (Plasmoid)
│   ├── package/             # Plasmoid paketi
│   │   ├── metadata.json    # KPlugin Plasma meta verileri
│   │   └── contents/
│   │       ├── ui/          # QML arayüz bileşenleri (Kirigami / PlasmaComponents3)
│   │       ├── code/        # JavaScript iş mantığı ve AlAdhan API istemcisi
│   │       └── config/      # KConfigXT ayar tanımları
│   ├── scripts/             # Kurulum, paketleme ve test betikleri
│   └── tests/               # QML birim testleri
│
├── .gitignore               # Birleşik Git yoksayma kuralları
├── LICENSE                  # MIT Lisansı
└── README.md                # Ana dokümantasyon
```

### Git Dalları (Branches)

- **`main`**: Hem GNOME hem de KDE eklentilerini içeren birleşik monorepo ana dalı.
- **`gnome`**: Sadece GNOME Shell eklentisini kök dizinde barındıran bağımsız dal (`namazvakti-gnome` ile birebir uyumlu).
- **`kde`**: Sadece KDE Plasma eklentisini kök dizinde barındıran bağımsız dal (`namazvakti-kde` ile birebir uyumlu).

---

## 🚀 Kurulum Kılavuzları / Installation Guides

### 1. GNOME Shell Eklentisi / GNOME Extension

#### Gereksinimler:
- GNOME Shell 45, 46, 47, 48, 49 veya 50
- `glib2` (`glib-compile-schemas`)
- `gettext` (`msgfmt`)

#### Adım Adım Kurulum:

```bash
# 1. Depoyu klonlayın veya dizine gidin
cd gnome

# 2. Çeviri dosyalarını derleyin
./compile_translations.sh

# 3. Ayar şemasını derleyin
glib-compile-schemas schemas/

# 4. Eklenti dizinine kopyalayın
mkdir -p ~/.local/share/gnome-shell/extensions/namaz-vakti-gnome@local
cp -r extension.js prefs.js metadata.json stylesheet.css schemas src locale ~/.local/share/gnome-shell/extensions/namaz-vakti-gnome@local/

# 5. GNOME Shell'i yeniden başlatın / oturumu yenileyin:
#    - Wayland kullanıyorsanız: Oturumu kapatıp (Log out) tekrar açın.
#    - X11 kullanıyorsanız: Alt + F2 tuşlarına basın, 'r' yazıp Enter'a basın.

# 6. Eklentiyi etkinleştirin
gnome-extensions enable namaz-vakti-gnome@local
```

#### Tercihler / Ayarlar:
Ayarlar penceresini açmak için:
```bash
gnome-extensions prefs namaz-vakti-gnome@local
```
*(Veya GNOME Uzantılar / Extension Manager uygulamasından ayarlar simgesine tıklayın).*

---

### 2. KDE Plasma 6 Uygulamacığı (Plasmoid) / KDE Plasma Applet

#### Gereksinimler:
- KDE Plasma 6 (Plasma 6.0+)
- Qt 6
- `kpackagetool6`

#### Adım Adım Kurulum:

```bash
# 1. KDE dizinine gidin
cd kde

# 2. Yerel kurulum betiğini çalıştırın
./scripts/install-local.sh
```

#### Panele Ekleme:
1. Plasma panelinize sağ tıklayın ve **Gereç Ekle... (Add Widgets...)** seçeneğini seçin.
2. Arama çubuğuna **Namaz Vakti KDE** yazın.
3. Uygulamacığı sürükleyip panelinize veya masaüstünüze bırakın.

#### Kaldırma:
```bash
cd kde
./scripts/uninstall-local.sh
```

---

## 🛠️ Geliştirme ve Test / Development & Testing

### GNOME Eklentisi:
- **Çevirileri Derleme:**
  ```bash
  cd gnome && ./compile_translations.sh
  ```
- **Testleri Çalıştırma:**
  ```bash
  cd gnome && ./scripts/test.sh
  ```
- **Logları İnceleme:**
  ```bash
  journalctl -f -o cat /usr/bin/gnome-shell | grep -i namaz
  ```
- **Paketleme (`.zip`):**
  ```bash
  cd gnome
  python3 -c "
  import zipfile, os
  files = ['extension.js', 'prefs.js', 'metadata.json', 'stylesheet.css', 'schemas/org.gnome.shell.extensions.namaz-vakti-gnome.gschema.xml', 'schemas/gschemas.compiled']
  with zipfile.ZipFile('dist/namaz-vakti-gnome.zip', 'w', zipfile.ZIP_DEFLATED) as z:
      for f in files: z.write(f)
      for r, d, fls in os.walk('src'):
          for f in fls: z.write(os.path.join(r, f))
      for r, d, fls in os.walk('locale'):
          for f in fls: z.write(os.path.join(r, f))
  "
  ```

### KDE Plasma Eklentisi:
- **Testleri Çalıştırma:**
  ```bash
  cd kde && ./scripts/test.sh
  ```
- **Logları İnceleme:**
  ```bash
  journalctl --user -f | grep -i NamazVaktiKDE
  ```
- **Paketleme (`.plasmoid` & `.zip`):**
  ```bash
  cd kde && ./scripts/package.sh
  ```

---

## 💾 Yedek Repolar / Standalone Backups

Bu monorepo projenin ana merkezidir. Ancak her iki masaüstü ortamının bağımsız geçmişi ve ayrı depoları yedek olarak korunmaktadır:
- 🔵 **GNOME Shell:** [alicontarli/namazvakti-gnome](https://github.com/alicontarli/namazvakti-gnome)
- 🟢 **KDE Plasma 6:** [alicontarli/namazvakti-kde](https://github.com/alicontarli/namazvakti-kde)

---

## 📄 Lisans / License

Bu proje [MIT Lisansı](LICENSE) kapsamında lisanslanmıştır. Detaylar için `LICENSE` dosyasına bakınız.
