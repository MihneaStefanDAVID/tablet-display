<img src="icon.png" width="96" alt="Tablet Display icon">

# Tablet Display

**Turns a tablet into a wireless second monitor for your Mac. Open the app to switch it on, open it again to switch it off.**

The Mac gets a real extra 1920 × 1200 screen, so you can drag windows onto it. That screen is streamed to the tablet.

## How it works

```
Mac: virtual display  →  Sunshine (streams it)  →  network  →  Moonlight on the tablet
```

- **App is off →** it opens a Terminal window and runs `sunshine-vd`, which creates the virtual display and starts [Sunshine](https://github.com/LizardByte/Sunshine). On the tablet, open [Moonlight](https://moonlight-stream.org) and choose **Desktop**.
- **App is on →** it asks whether to stop. Choosing **Stop** shuts down the stream and removes the virtual screen.

It runs through Terminal on purpose: macOS grants Screen Recording and Accessibility permissions per app, and this way the helper uses the ones Terminal already has.

> **Tablet Display or [Tablet](https://github.com/MihneaStefanDAVID/tablet)?**
> *Tablet Display* uses the tablet as an **extra screen for the Mac**.
> *Tablet* does the opposite: it shows the **tablet's screen on the Mac**.

## Requirements

- macOS, with Screen Recording and Accessibility allowed for Terminal
- Sunshine installed on the Mac
- The `sunshine-vd` command-line helper at `~/.local/bin/sunshine-vd`. It is a separate program and is **not included in this repo**; without it the app cannot create the display.
- Moonlight on the tablet, paired once with Sunshine

## Build

```bash
./build.sh
open "dist/Tablet Display.app"
```

To use another resolution, change `--width 1920 --height 1200` in `Tablet Display.applescript` and build again.

## Files

| File | Purpose |
| --- | --- |
| `Tablet Display.applescript` | The on/off switch: the whole app |
| `build.sh` | Compiles it into `dist/Tablet Display.app` and adds the icon |
