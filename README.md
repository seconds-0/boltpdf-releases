# BoltPDF Releases

Download the latest macOS, Windows & Android builds cleanly from the web page:

👉 **https://seconds-0.github.io/boltpdf-releases/**

- **Latest version:** `v0.5.1` (build `313`)
- **Release notes:** macOS & Windows Responsiveness Update: demand-driven idle-pausing 120 Hz Metal display link (0% idle CPU & zero background-tab wakeups), non-blocking File -> Open sheet with modal Metal pause, zero double-layout on maximized tab opens, modern Windows IFileOpenDialog with multi-select & long-path support, modal D3D11 render pause, and non-blocking DXGI frame-slot wait.
- **macOS auto-update feed:** `https://raw.githubusercontent.com/seconds-0/boltpdf-releases/main/latest.json`
- **Windows auto-update feed:** `https://raw.githubusercontent.com/seconds-0/boltpdf-releases/main/win-latest.json`
- **Android auto-update feed:** `https://raw.githubusercontent.com/seconds-0/boltpdf-releases/main/android-latest.json`

## 1-Line macOS Installer (optional)

```sh
curl -fsSL https://raw.githubusercontent.com/seconds-0/boltpdf-releases/main/install.sh | sh
```

## Homebrew (macOS)

```sh
brew tap seconds-0/boltpdf-releases https://github.com/seconds-0/boltpdf-releases && brew install --cask boltpdf
```

## Chrome Extension

Download `BoltPDF-chrome-ext.zip` from the [latest release](https://github.com/seconds-0/boltpdf-releases/releases/latest), unzip it into a folder you will keep, then open `chrome://extensions`, turn on **Developer mode**, click **Load unpacked** and pick that folder.
