# 🚛 ETS2 / ATS Stream Overlay Cockpit v0.0.5

[![Release](https://img.shields.io/badge/Release-v0.0.5-00e5ff?style=flat)](https://github.com/FooZzee/stream-overlay-cockpit/releases/tag/v0.0.5)
[![Platform](https://img.shields.io/badge/Platform-Windows_x64-0078d4?style=flat)](https://github.com/FooZzee/stream-overlay-cockpit)
[![SCS SDK](https://img.shields.io/badge/SCS_SDK-1.16-f59e0b?style=flat)](https://modding.scssoft.com/wiki/Documentation/Engine/SDK/Telemetry)
[![OBS Studio](https://img.shields.io/badge/OBS_Studio-28%2B-5c5cf0?style=flat)](https://obsproject.com/)
[![License: All Rights Reserved](https://img.shields.io/badge/License-All_Rights_Reserved-ef4444?style=flat)](./LICENSE)

[🇬🇧 English](#english) • [🇷🇺 Русский](#russian)

---

<a id="english"></a>
## 🇬🇧 English

> [!IMPORTANT]
> **v0.0.5** restores the dedicated **`300×450 px` vertically-centered right matte 3D chat carousel** (`5m Chat → 1m Poll !0–!5 → 5m Chat → 1m Socials`) with full `?demo=1`, `?fast=1`, and `?view=` support, fixes the WPF Configurator **`Show` (`.Password`) crash**, fixes nested-brace `config.js` parsing, synchronizes all components to **`v0.0.5`**, and strips GitHub-only promo assets from portable `.zip` and `.exe` installers.

### What's New
- **Fixed `300×450 px` 3D Chat Carousel (`ets2-chat-3d.css`, `ets2-chat-carousel.js`, `ets2-chat.js`):** Overrode legacy bottom-right dock geometry with `position: fixed; width: 300px; height: 450px; right: 5px; top: 50%; transform: translateY(-50%)`, enforced `flex: 0 0 auto` multi-line message wrapping (`overflow-wrap: anywhere`) so messages no longer collapse into a single line, added `pagehide` timer cleanup, and added rich multi-line `?demo=1` chat + badge/emote + `!0–!5` poll seeding.
- **Fixed WPF Configurator Token Toggle & Nested Config Saving (`scripts/configurator.ps1`):** Replaced unbound event closures with `$sender.Tag` context and `[PasswordBox]`/`[TextBox]` type checks to eliminate `The property 'Password' cannot be found on this object` on clicking "Show / Показать"; replaced `[^}]*?` matching with balanced-brace section spans and `$`-safe regex evaluators so nested `chatCommands.commands` settings (`cbRadioMinRole`, `honkMinRole`, cooldowns) round-trip cleanly.
- **Codebase Audit & `v0.0.5` Version Sync:** Synchronized `v0.0.5` across `ets2-telemetry.js`, `ets2-updater.js`, `ets2-config.js` (added missing `displayUnit: 'auto'` default), `ets2-desktop.html`, `config.example.js`, `installer.ps1`, `updater.ps1`, and `InstallerApp.cs`.
- **Clean Runtime Packaging (`scripts/build-release.ps1`):** Setup `.exe` and portable `.zip` now bundle strictly runtime overlay files only, excluding GitHub banners, `rTruckSim.png`, `assets/previews/`, `README*.md`, and build scripts, while `_dist_github\` receives the complete repository docs and showcase media.
- **Flagship Documentation & rTruckSim Attribution:** Added localized promo banners (`Stream_Overlay_Cockpit_RU.jpg` / `Stream_Overlay_Cockpit_EN.jpg`), expanded full module/OBS/URL/FAQ guides, and added clickable `rTruckSim.png` (`Telemetry data format based on rTruckSim (https://rtrucksim.fr/)`) with `rtrucksim_telemetry.dll` isolation notice.

[![Support Project](https://img.shields.io/badge/Support_Project-FF5E5B?style=for-the-badge&logo=heart&logoColor=white)](https://www.donationalerts.com/r/foozzee)

---

<a id="russian"></a>
## 🇷🇺 Русский

> [!IMPORTANT]
> **Релиз v0.0.5** возвращает правую **матовую 3D-карусель чата `300×450 px`** строго по вертикальному центру (`Чат 5 мин → Опросник !0–!5 1 мин → Чат 5 мин → Соцсети 1 мин`) с полноценным режимом `?demo=1` / `?fast=1` / `?view=`, исправляет падение кнопки **«Показать»** (`.Password`) и сохранение вложенных секций в WPF-конфигураторе, синхронизирует версию **`v0.0.5`** во всех модулях и очищает `.zip`/`.exe` от лишних GitHub-файлов.

### Главные нововведения
- **Исправление 3D-карусели чата `300×450 px` (`ets2-chat-3d.css`, `ets2-chat-carousel.js`, `ets2-chat.js`):** док чата зафиксирован справа по центру (`width: 300px; height: 450px; right: 5px; top: 50%; transform: translateY(-50%)`), задано `flex: 0 0 auto` и перенос строк (`overflow-wrap: anywhere`) для исключения схлопывания в одну строку, добавлена очистка таймеров по `pagehide` и генерация многострочных демо-сообщений с бейджами, смайлами и голосами `!0–!5` по `?demo=1`.
- **Исправление WPF-конфигуратора (`scripts/configurator.ps1`):** привязка `Wire-SecretToggle` переведена на `$sender.Tag` с проверкой типов `[PasswordBox]` / `[TextBox]` (устранено исключение `The property 'Password' cannot be found on this object` при нажатии «Показать»); чтение и запись секций `config.js` переведены на балансировку фигурных скобок и безопасную подстановку без искажения символа `$`.
- **Аудит и синхронизация `v0.0.5`:** версия `v0.0.5` выровнена в `ets2-telemetry.js`, `ets2-updater.js`, `ets2-config.js` (добавлен дефолт `displayUnit: 'auto'`), `ets2-desktop.html`, `config.example.js`, `installer.ps1`, `updater.ps1` и `InstallerApp.cs`.
- **Чистая сборка `.exe` и portable `.zip`:** в пользовательский пакет теперь попадают только файлы, необходимые для работы оверлея (без промо-баннеров `Stream_Overlay_Cockpit_*.jpg`, `rTruckSim.png`, тяжёлых скриншотов `assets/previews/`, `README*.md`, `RELEASE_NOTES_*` и `build-release.ps1`).
- **Обновлённая документация и блок rTruckSim:** добавлены баннеры `Stream_Overlay_Cockpit_RU.jpg` и `Stream_Overlay_Cockpit_EN.jpg`, подробное техническое описание всех модулей, настройка OBS и кликабельный блок [rTruckSim](https://rtrucksim.fr/) (`Формат телеметрических данных основан на rTruckSim (https://rtrucksim.fr/)`).

[![Поддержать проект](https://img.shields.io/badge/Поддержать_проект-FF5E5B?style=for-the-badge&logo=heart&logoColor=white)](https://www.donationalerts.com/r/foozzee)

---

### Автор проекта — FooZzee
- **GitHub:** https://github.com/FooZzee/stream-overlay-cockpit
- **Сайт:** https://foozzee.ru
- **Twitch:** https://twitch.tv/foozzee
- **YouTube:** https://youtube.com/@foozzee
- **Telegram:** https://t.me/foozzeestream
- **VK:** https://vk.ru/gtfun
- **DonationAlerts:** https://www.donationalerts.com/r/foozzee

Copyright (c) 2026 FooZzee. All Rights Reserved.
