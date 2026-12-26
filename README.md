# KageVision — Jutsu Cam 🥷

**Vanish from Google Meet like a ninja.** Flash a jutsu — smoke, lightning, crows, a substitution log — and you're **gone**: the meeting sees a frozen empty room. Flash a two-hand seal and you're back.

Two versions live in this repo:

| Version | Where | What it is |
|---|---|---|
| 🌐 **Jutsu Cam web app** | `main` → `index.html` | Runs in any browser — Windows, macOS, Android, iOS. **This is what Vercel serves.** |
| 🖥️ **Desktop app** | [`desktop-app` branch](https://github.com/arpitnayan123-bot/Facecam/archive/refs/heads/desktop-app.zip) | Original Windows WPF app (.NET 10) with native DirectShow virtual camera |

## The vanish, exactly

1. **Visible** — the meeting sees your normal camera.
2. **VANISH** (button, `V`, or an open palm held 0.25s) — your jutsu plays over you while you fade out. When the smoke clears, the meeting sees a **frozen empty room** — your AI-captured clean background. You are not in it.
3. **RETURN** (button, `B`, or a two-hand seal) — the jutsu plays in reverse and you're back.

All of it happens on-device. Frames never leave the browser.

## All 13 jutsu — wired to both vanish and return

Smoke Burst 💨 · Substitution 🪵 (leaves the log while you're gone) · Lightning ⚡ · Apparition 👻 · Crows 🐦 · Leaves 🍃 · Portal 🌀 · Vortex 🌪️ · Beam 🔆 · Speed 🚄 · Blink 🌓 · Flash 🌟 · Rain 🌧️

## Jutsu timing

- **Vanish animation** 0.4–3.0s and **Return animation** 0.4–3.0s sliders
- **Speed presets**: Snappy (Naruto-fast) · Cinematic (anime episode) · Dramatic (boss fight)
- **Auto-return** (optional): reappear automatically after 2–30s hidden; off by default to stay gone until you choose

## The empty room

The app quietly learns your background while you're visible (AI person mask). For a perfect vanish: step out of frame → **Recapture empty room (3s)** → step back in. Other hidden backdrops: Black, Frozen blur, Studio, Neon, Sunset, or a custom image.

## Using it in Google Meet

Browsers can't register a system camera, so route the page through OBS (2 minutes, once):

1. Open the site, enable the camera, capture your empty room.
2. OBS → Sources → **+** → **Browser** → paste the site URL → OK.
3. OBS → **Start Virtual Camera**.
4. Google Meet → Settings → Video → camera = **OBS Virtual Camera**. Now vanish live.

On phones: record the vanish as a clip (⏺) and share it. Shortcuts: `V` vanish · `B` return · `S` snapshot · `R` record · `M` mirror · `F` fullscreen.

## Tech

- Single self-contained `index.html` — no build step, no backend, works on any static host
- MediaPipe Tasks Vision (Selfie Segmentation + Hand Landmarker) running fully in-browser via WASM/WebGPU — loaded once from Google's CDN
- Canvas compositing pipeline: frozen clean-plate backdrop → masked person → effect layer
- Front camera only; all settings persisted locally

## Desktop app (`desktop-app` branch)

1. [Download the zip](https://github.com/arpitnayan123-bot/Facecam/archive/refs/heads/desktop-app.zip) and unzip somewhere permanent.
2. Run `1-Setup-VirtualCamera.bat` as Administrator.
3. Open `KageVision.exe`, unlock with your device ID + access code, select **DirectShow Softcam** in your meeting app — native virtual camera, no OBS needed.

## Deploy

Any static host. Vercel: connect the repo — `main` has no build step and serves `index.html` directly.
