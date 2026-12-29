# ReallyFastPDF Releases

Download the latest macOS, Windows & Android builds cleanly from the web page:

👉 **https://reallyfastpdf.com/**

- **Latest version:** `v0.5.26` (build `338`)
- **Release notes:** macOS toolbar polish, non-blocking hover tooltips & Raycast-style Commands (Cmd+K) launcher; live fullscreen titlebar clearance & right-edge page scrubber; Chrome extension In-tab Wasm default, zero-flash scrubbing & custom highlight color picker; complete ReallyFastPDF rebrand & nested xref repair.
- **macOS auto-update feed:** `https://raw.githubusercontent.com/seconds-0/reallyfastpdf-releases/main/latest.json`
- **Windows auto-update feed:** `https://raw.githubusercontent.com/seconds-0/reallyfastpdf-releases/main/win-latest.json`
- **Android auto-update feed:** `https://raw.githubusercontent.com/seconds-0/reallyfastpdf-releases/main/android-latest.json`

## 1-Line macOS Installer (optional)

```sh
curl -fsSL https://raw.githubusercontent.com/seconds-0/reallyfastpdf-releases/main/install.sh | sh
```

## Homebrew (macOS)

```sh
brew tap seconds-0/reallyfastpdf-releases https://github.com/seconds-0/reallyfastpdf-releases && brew install --cask reallyfastpdf
```

## Chrome Extension

Download `ReallyFastPDF-chrome-ext.zip` from the [latest release](https://github.com/seconds-0/reallyfastpdf-releases/releases/latest), unzip it into a folder you will keep, then open `chrome://extensions`, turn on **Developer mode**, click **Load unpacked** and pick that folder.
