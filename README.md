# ReallyFastPDF Releases

Download the latest macOS, Windows & Android builds cleanly from the web page:

👉 **https://reallyfastpdf.com/**

- **Latest version:** `v0.5.16` (build `328`)
- **Release notes:** Pure-Blood Polish (v0.5.16): Unified #FF4D00 signal-orange theme accent across Pure-Blood macOS (toolbar, editor, overlays, forms, signature picker, folder search, and command palette); cached pre-save editor overlays off the 120 Hz frame path; real Pure-Blood memory accounting and shared image-slab shedding on low-memory trim (iOS/macOS/Windows); fixed Windows diagnostics engine label ('blood'); removed ~123k lines of legacy MuPDF/Hayro cruft and decomposed large modules across Blood, Windows, and Android.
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
