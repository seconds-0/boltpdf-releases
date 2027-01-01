# ReallyFastPDF Releases

Download the latest macOS, Windows & Android builds cleanly from the web page:

👉 **https://reallyfastpdf.com/**

- **Latest version:** `v0.5.28` (build `340`)
- **Release notes:** Smart Copy Table recall 25.9% -> 89.7% (ICDAR 2013), Persian ZWNJ & Urdu Nastaliq RTL extraction fixes, plus new Pure-Blood rfp Agent CLI & 15-tool MCP server (visual coordinate grids, freeRects layout inspection, scratch PDF/form creation, image placement, background/OCG layers, AES-256 R=6 encryption, and zero-leak true redaction).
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
