# KageVision / Facecam

**KageVision** is an AI anime virtual camera. This repository contains two versions:

| Version | Where | What it is |
|---|---|---|
| 🌐 **Web app** | `main` branch → `index.html` | Runs in any browser — Windows, macOS, Linux, Android, iOS. **This is what Vercel serves.** |
| 🖥️ **Desktop app** | [`desktop-app` branch](https://github.com/arpitnayan123-bot/Facecam/archive/refs/heads/desktop-app.zip) | Original Windows WPF app (.NET 10) with true virtual-camera output via DirectShow Softcam |

## 🌐 Web app (this branch)

A single self-contained `index.html` — no build step, no framework, no backend. Deploy it anywhere static (Vercel, Netlify, GitHub Pages) and it just works.

### Features
- **AI person matting** — MediaPipe Selfie Segmentation keeps you in frame and replaces the background: black, blurred, studio / neon / sunset gradients, or your own image
- **13 anime teleport effects** — Apparition, Beam, Blink, Crows, Flash, Leaves, Lightning, Portal, Rain, Smoke Burst, Speed, Substitution (yes, with the log 🪵), Vortex
- **Ninja hand-sign trigger** — MediaPipe Hand Landmarker detects an open palm or two-hand seal; hold it ~0.2s and the jutsu fires (with a charge ring + cooldown)
- **Snapshot & clip recording** — PNG snapshots and WebM/MP4 clips, downloaded instantly
- **Responsive UI** — desktop sidebar layout, mobile stacked layout
- **100% private** — every frame is processed on-device; nothing is ever uploaded

### Use it
1. Open the deployed site (HTTPS is required for camera access — Vercel provides it).
2. Click **Enable Camera**.
3. Pick a background, a teleport style, and trigger with the ⚡ button, the `T` key, or a ninja sign.

Shortcuts: `T` teleport · `S` snapshot · `R` record · `M` mirror · `F` fullscreen.

### Use it as a webcam in Zoom / Meet / Teams
Browsers can't register a system virtual camera, so route the page through OBS:
1. OBS → Sources → **+** → **Browser** → paste the site URL.
2. **Start Virtual Camera** in OBS.
3. Select **OBS Virtual Camera** in your meeting app.

### AI models
Loaded once from Google's CDN, then executed fully in-browser via WebAssembly/WebGPU:
- `selfie_segmenter.tflite` (background matting)
- `hand_landmarker.task` (21-point hand tracking)

## 🖥️ Desktop app (`desktop-app` branch)

The original Windows build with true virtual-camera output:

1. [Download the zip](https://github.com/arpitnayan123-bot/Facecam/archive/refs/heads/desktop-app.zip) and unzip somewhere permanent.
2. Run `1-Setup-VirtualCamera.bat` as Administrator (registers the DirectShow Softcam + firewall rules).
3. Open `KageVision.exe`, unlock with your device ID + access code, and select **DirectShow Softcam** in Zoom / Teams / Discord / OBS.

## Deployment

Any static host works — for Vercel just connect the repo; `main` has no build step and serves `index.html` directly.
