# ReallyFastPDF Releases

Download the latest macOS, Windows & Android builds cleanly from the web page:

👉 **https://reallyfastpdf.com/**

- **Latest version:** `v0.5.15` (build `327`)
- **Release notes:** Pure-Blood Everywhere (v0.5.15): macOS, Windows, Android, and iOS now all run on the Pure-Blood PDF engine (zero Rust, 57/57 faster than Rust Hayro). Android: 16 KiB-aligned libbolt_blood.so, top-bar Sign & Fill, all 5 signature vault kinds, Flatten Fields, Fill Undo, and PDF page rotation. Windows: standalone single-EXE Pure-Blood BoltPDF.exe, Ctrl+Z undo, Flatten Fields, active tool highlight, and live signature previews. iOS: Pure-Blood BoltPhone with synced sidecar highlights, notes, and page rotations.
- **macOS auto-update feed:** `https://raw.githubusercontent.com/seconds-0/boltpdf-releases/main/latest.json`
- **Windows auto-update feed:** `https://raw.githubusercontent.com/seconds-0/boltpdf-releases/main/win-latest.json`
- **Android auto-update feed:** `https://raw.githubusercontent.com/seconds-0/boltpdf-releases/main/android-latest.json`

## 1-Line macOS Installer (optional)

```sh
curl -fsSL https://raw.githubusercontent.com/seconds-0/boltpdf-releases/main/install.sh | sh
```

## Homebrew (macOS)

```sh
brew tap seconds-0/boltpdf-releases https://github.com/seconds-0/boltpdf-releases && brew install --cask reallyfastpdf
```

## Chrome Extension

Download `ReallyFastPDF-chrome-ext.zip` from the [latest release](https://github.com/seconds-0/boltpdf-releases/releases/latest), unzip it into a folder you will keep, then open `chrome://extensions`, turn on **Developer mode**, click **Load unpacked** and pick that folder.
