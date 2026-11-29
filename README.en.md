<div align="center">
  <img src="./assets/img/Stream_Overlay_Cockpit_EN.jpg" alt="ETS2 / ATS Stream Overlay Cockpit — Banner (EN)" width="600" />
</div>

<br />

<div align="center">
  <img src="./assets/img/logo.png" alt="ETS2 / ATS Stream Overlay Cockpit Logo" width="124" />
  <h1>ETS2 / ATS Stream Overlay Cockpit</h1>
  <p><strong>Zero-Blur 60 FPS Telemetry HUD &amp; Matte 3D Chat for Euro Truck Simulator 2 and American Truck Simulator</strong></p>

  [![Release](https://img.shields.io/badge/Release-v0.0.5-00e5ff?style=flat)](https://github.com/FooZzee/stream-overlay-cockpit/releases/tag/v0.0.5)
  [![Platform](https://img.shields.io/badge/Platform-Windows_x64-0078d4?style=flat)](https://www.microsoft.com/windows)
  [![SCS SDK](https://img.shields.io/badge/SCS_SDK-1.16-f59e0b?style=flat)](https://modding.scssoft.com/wiki/Documentation/Engine/SDK/Telemetry)
  [![OBS Studio](https://img.shields.io/badge/OBS_Studio-28%2B-5c5cf0?style=flat)](https://obsproject.com/)
  [![FPS](https://img.shields.io/badge/60_FPS-Zero_Blur-22c55e?style=flat)](#architecture-en)
  [![License](https://img.shields.io/badge/License-All_Rights_Reserved-ef4444?style=flat)](./LICENSE)

  <br />

  [![Support Project](https://img.shields.io/badge/Support_Project-FF5E5B?style=for-the-badge&logo=heart&logoColor=white)](https://www.donationalerts.com/r/foozzee)

  <p>
    <a href="./README.md">README.md</a> ·
    <a href="./README.ru.md">Русский (README.ru.md)</a> ·
    <a href="./CHANGELOG.en.md">Changelog</a> ·
    <a href="./commands.en.md">Commands &amp; API</a> ·
    <a href="./RELEASE_NOTES_v0.0.5.md">Release v0.0.5</a>
  </p>
</div>

---

## Live Interface Showcase

<div align="center">
  <p><strong>16:9 Widescreen Cockpit HUD — 1920×1080 / 2560×1440 @ 60 FPS</strong></p>
  <img src="./assets/previews/preview-cockpit-16x9.png" alt="ETS2 / ATS Stream Overlay Cockpit 16:9" width="100%" />
</div>

<table>
  <tr>
    <td width="50%" align="center" valign="top">
      <strong>Universal 4:3 Webcam Frame</strong><br />
      <img src="./assets/previews/preview-cockpit-4x3.png" alt="4:3 Standard Webcam Frame" width="100%" />
      <p>Cluster-height aligned camera frame (<code>325×244 px @ 1080p</code> | <code>397×298 px @ 1440p</code>) with an integrated live trip clock, smooth <code>10px</code> corner radius, and opaque <code>#0B0F17</code> gauges.</p>
    </td>
    <td width="50%" align="center" valign="top">
      <strong>Matte 3D Game Rating Poll (<code>!0–!5</code>)</strong><br />
      <img src="./assets/previews/preview-poll-3d.png" alt="Matte 3D Game Rating Poll" width="100%" />
      <p>Right-centered <code>300×450 px</code> 3D carousel face: three borderless <code>rgba(14, 16, 20, 0.70)</code> blocks capturing votes before <code>hideCommands</code> and computing the <code>1–5</code> rating without <code>!0</code> distortion.</p>
    </td>
  </tr>
</table>

---

## Desktop Suite & Custom Icons

<table>
  <tr>
    <td width="33.3%" align="center" valign="top">
      <img src="./assets/previews/icon-bridge.png" alt="Overlay Bridge Icon" width="72" /><br />
      <strong><code>Overlay Bridge</code></strong><br />
      <sub>Local HTTP telemetry bridge (<code>127.0.0.1:30002</code>) streaming SCS SDK 1.16 Shared Memory packets to OBS with near-zero CPU overhead.</sub>
    </td>
    <td width="33.3%" align="center" valign="top">
      <img src="./assets/previews/icon-configurator.png" alt="Overlay Configurator Icon" width="72" /><br />
      <strong><code>Overlay Configurator</code></strong><br />
      <sub>Focused WPF utility for Twitch, DonationAlerts, poll <code>gameTitle</code>, 3D carousel timings, social links, and per-command cooldowns.</sub>
    </td>
    <td width="33.3%" align="center" valign="top">
      <img src="./assets/previews/icon-updater.png" alt="Overlay Update Icon" width="72" /><br />
      <strong><code>Overlay Update</code></strong><br />
      <sub>GitHub release updater syncing newer builds while preserving your local <code>config.js</code> credentials and preferences.</sub>
    </td>
  </tr>
</table>

---

<a id="architecture-en"></a>
## Architecture & Performance (60 FPS Zero-Blur)

```text
ETS2 / ATS Shared Memory ─▶ overlayobs_foozzee_telemetry.dll ─▶ Local HTTP Bridge (127.0.0.1:30002) ─▶ OBS Browser Source @ 60 FPS (Zero Blur)
```

In OBS Studio's embedded Chromium engine, CSS `backdrop-filter: blur` forces full-frame offscreen compositing passes on every tick, causing frame pacing drops when combined with live telemetry and chat updates. **Stream Overlay Cockpit** eliminates blur entirely:

- **Solid Matte Surfaces:** the cockpit cluster renders over an opaque `#0B0F17` backdrop, while the right-side 3D chat carousel (`300×450 px`) uses clean `rgba(14, 16, 20, 0.70)` matte pills without borders or heavy shadows.
- **Height-Bounded DOM Pruning:** incoming messages automatically evict older nodes once content exceeds the `450 px` slot height, keeping frame times locked at 60 FPS during active chat bursts.
- **Direct Local Pipeline:** `overlayobs_foozzee_telemetry.dll` reads simulator memory directly and serves it over `127.0.0.1:30002` with no external cloud relay.

---

## Detailed Module Breakdown

### 1. Cockpit Telemetry Cluster (`Cockpit HUD`)
- **Primary Gauges:** `0–160` speedometer (`km/h` / `mph`), zone-colored tachometer, and live transmission gear indicator (`R`, `N`, `A1–A12` / `C1–C2`).
- **Truck Systems:** pneumatic air pressure, fuel level, coolant and oil temperatures, odometer, and lighting / cruise control / retarder status indicators.
- **Controls & Wear:** real-time pedal travel bars (throttle, brake, clutch), steering wheel angle indicator, and wear percentages for truck, trailer, and cargo.
- **Bottom Job Bar:** origin and destination cities, cargo name, remaining distance, live calculated **ETA**, and delivery payout.

### 2. Universal Webcam Frame (`4:3` & `16:9`)
- **Exact Dimensions:** `325×244 px` (`4:3`) and `384×216 px` (`16:9`) at `1080p`; `397×298 px` (`4:3`) and `464×261 px` (`16:9`) at `1440p`.
- **Details:** clean `10px` rounded corners, integrated live trip clock, and instant aspect ratio switching via URL query (`?cam=16x9`) or developer console.

### 3. Right-Centered 3D Chat `300×450 px`, Infinite Carousel & `!0–!5` Poll
- **Fixed Geometry & Multi-Line Wrapping:** pinned vertically centered on the right (`position: fixed; width: 300px; height: 450px; right: 5px; top: 50%; transform: translateY(-50%)`) with explicit `flex: 0 0 auto` and `overflow-wrap: anywhere` so multi-line messages wrap cleanly without collapsing.
- **Chat Rendering:** native Twitch IRC emotes parsed accurately via Unicode code points (`Array.from`), **7TV / BTTV / FFZ** emote support, and real **Twitch GQL** badges with clean text fallbacks.
- **Infinite 3D Carousel (`perspective: 1000px`, `rotateY(180deg)` ~`0.8s`):** smooth flip with hidden inactive face (`opacity: 0; pointer-events: none;`) cycling continuously: **`5m Chat → 1m Poll (!0–!5) → 5m Chat → 1m Socials Card`**.
- **Smart `!0–!5` Poll:** votes are intercepted before `hideCommands` filtering; `!0` counts in the bar distribution without dragging down the `1–5` average score. Manual `chat.gameTitle` overrides `auto` game detection.

### 4. Interactive Twitch Chat Commands (7 Commands)

Command dispatch is handled by `ets2-chat.js`. Per-command toggles and cooldown timers are configured in **`Overlay Configurator`** (or directly in `config.js`).

| Command | Aliases | Overlay Action & Telemetry Returned |
| :--- | :--- | :--- |
| **`!honk`** | `!гудок`, `!фафа`, `!клаксон` | Plays the truck air horn sound and triggers a visual cluster response respecting cooldowns. |
| **`!cb`** | `!рация`, `!сиби` | Displays a viewer message on the in-cockpit CB radio screen. |
| **`!route`** | `!job`, `!рейс`, `!маршрут`, `!груз` | Shows current job details: origin, destination, cargo, mass, remaining distance, and payout. |
| **`!stats`** | `!стата`, `!статистика`, `!стрим` | Prints live session summary: distance driven, completed deliveries, and total earnings. |
| **`!truck`** | `!тягач`, `!автобус`, `!машина` | Displays truck make/model, active gear, cruise control state, and component wear. |
| **`!driver`** | `!водитель`, `!права`, `!рейтинг` | Shows the driver profile card with active haul status and key stats. |
| **`!bet`** | `!ставка` | Interactive trip outcome / ETA prediction command for chat viewers. |

### 5. Shatter Stream Alerts & Bilingual Setup (`RU / EN`)
- **Stream Alerts:** DonationAlerts donations, subs, follows, and raids slide smoothly from behind the cluster and finish with a particle shatter dispersion effect.
- **Installer & Configurator:** auto-sized WPF wizard (`SizeToContent.Height`) with live `Русский / English` toggle (saved to `config.js` and `InstallLanguage`), automatic `overlayobs_foozzee_telemetry.dll` deployment, and safe `Uninstall.exe` preserving `config.js` when the config removal checkbox is unchecked.

---

## Step-by-Step Installation & OBS Studio Setup

> [!IMPORTANT]
> When adding the overlay to OBS Studio, **you must uncheck "Local file"** — otherwise OBS strips URL query parameters (`?cam=16x9`, `?theme=ice`, `?view=poll`) and they will not apply.

1. **Install the Suite:**
   Run `Stream_Overlay_Cockpit_Setup_v0.0.5.exe`, select **English**, pick your destination folder (default `C:\Stream_Overlay_Cockpit`), and confirm detected ETS2 / ATS paths for `overlayobs_foozzee_telemetry.dll` installation.
2. **Configure (`Overlay Configurator`):**
   Open **`Overlay Configurator`** from your Desktop (or `Configure-Overlay.bat`) to set your Twitch channel, DonationAlerts socket token, poll `gameTitle` (`auto` or custom), social links, and command cooldowns.
3. **Add to OBS Studio:**
   - Create a new **Browser Source**.
   - **Uncheck "Local file"**.
   - Set **URL** to:
     - `4:3` webcam frame: `file:///C:/Stream_Overlay_Cockpit/ets2-desktop.html`
     - `16:9` webcam frame: `file:///C:/Stream_Overlay_Cockpit/ets2-desktop.html?cam=16x9`
   - Set dimensions to **`1920` × `1080`** (or `2560` × `1440`) and **`60` FPS**.
   - Uncheck **"Shutdown source when not visible"** so session statistics persist across scene switches.
4. **Launch Before Streaming:**
   Start **`Overlay Bridge`** from your Desktop before launching ETS2 or ATS.

---

## URL Query Parameters Reference

| Parameter | Example | Behavior |
| :--- | :--- | :--- |
| `?cam=4x3` / `?cam=16x9` | `ets2-desktop.html?cam=16x9` | Force webcam frame aspect ratio |
| `?theme=amber` / `?theme=ice` | `ets2-desktop.html?theme=ice` | Switch cockpit cluster backlight preset |
| `?view=chat` / `?view=poll` / `?view=socials` | `ets2-desktop.html?view=poll` | Pin a specific 3D-carousel face |
| `?fast=1` | `ets2-desktop.html?fast=1` | Accelerated 3D flip cycle (`6s / 4s`) for testing |
| `?demo=1` / `?test=1` | `ets2-desktop.html?demo=1&fast=1` | Multi-line demo chat messages (emotes, badges), `!0–!5` poll votes, and simulated telemetry |
| `?lang=en` / `?lang=ru` | `ets2-desktop.html?lang=en` | Force overlay UI language |
| `?units=kmh` / `?units=mph` | `ets2-desktop.html?units=mph` | Force speed units (`km/h` or `mph`) |

---

## Troubleshooting & FAQ

- **`?cam=16x9` or `?view=poll` is ignored in OBS:** verify that **"Local file" is unchecked** in Browser Source properties and the URL starts with `file:///`.
- **No telemetry data appears:** make sure **`Overlay Bridge`** is running and `overlayobs_foozzee_telemetry.dll` is located inside your game's `bin\win_x64\plugins` directory.
- **Will updating overwrite my Twitch or DonationAlerts tokens?** No — **`Overlay Update`** and `Uninstall.exe` (with config removal unchecked) preserve your existing `config.js`.

---

## Inspiration & Attribution

<div align="center">
  <a href="https://rtrucksim.fr/" target="_blank" rel="noopener noreferrer">
    <img src="./assets/img/rTruckSim.png" alt="rTruckSim" width="260" />
  </a>
</div>

<p><strong>ETS2 / ATS Stream Overlay Cockpit</strong> is an independent overlay project inspired by <a href="https://rtrucksim.fr/" target="_blank" rel="noopener noreferrer"><strong>rTruckSim</strong></a>, motivating the author to engineer a standalone zero-blur 60 FPS broadcast HUD with a matte 3D chat carousel, shatter alerts, and native desktop utilities.</p>

- **Telemetry Specification:** Telemetry data format based on rTruckSim (https://rtrucksim.fr/).
- **Plugin Isolation:** `overlayobs_foozzee_telemetry.dll` operates in an isolated Shared Memory segment and stays fully compatible without conflicting with `rtrucksim_telemetry.dll`.

---

## Author — FooZzee

<p align="left">
  <a href="https://github.com/FooZzee/stream-overlay-cockpit"><img src="https://img.shields.io/badge/GitHub-FooZzee-181717?style=flat&logo=github" alt="GitHub" /></a>
  <a href="https://foozzee.ru"><img src="https://img.shields.io/badge/Website-foozzee.ru-00e5ff?style=flat" alt="Website" /></a>
  <a href="https://twitch.tv/foozzee"><img src="https://img.shields.io/badge/Twitch-foozzee-9146FF?style=flat&logo=twitch&logoColor=white" alt="Twitch" /></a>
  <a href="https://youtube.com/@foozzee"><img src="https://img.shields.io/badge/YouTube-@foozzee-FF0000?style=flat&logo=youtube&logoColor=white" alt="YouTube" /></a>
  <a href="https://t.me/foozzeestream"><img src="https://img.shields.io/badge/Telegram-foozzeestream-26A5E4?style=flat&logo=telegram&logoColor=white" alt="Telegram" /></a>
  <a href="https://vk.ru/gtfun"><img src="https://img.shields.io/badge/VK-gtfun-0077FF?style=flat&logo=vk&logoColor=white" alt="VK" /></a>
  <a href="https://www.donationalerts.com/r/foozzee"><img src="https://img.shields.io/badge/DonationAlerts-foozzee-F57C00?style=flat" alt="DonationAlerts" /></a>
</p>

> Proprietary Freeware License (All Rights Reserved). Free personal use for live streams and video broadcasts; commercial resale, rebranding, or public redistribution of modified builds without written permission is prohibited. See [LICENSE](./LICENSE).  
> Copyright (c) 2026 FooZzee. All Rights Reserved.
