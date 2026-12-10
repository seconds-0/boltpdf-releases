# BoltPDF Releases

Download the latest macOS, Windows & Android builds cleanly from the web page:

👉 **https://seconds-0.github.io/boltpdf-releases/**

- **Latest version:** `v0.5.2` (build `314`)
- **Release notes:** BoltPDF now counts installs and weekly use, so we can see how widely it is used. The Mac, Windows and Android apps send a random install number, the platform and the app version after an install, after an update and once in each week you use the app. Installs also send the system version, and updates also send the previous app version. File names and PDF contents are never sent. To switch this off, turn off “Share install and usage counts”: in the BoltPDF menu on Mac, in the Ctrl+K list on Windows, or on the start screen on Android. That also deletes the number from your device. The download page now counts visits, download clicks and copied install commands, without cookies. On Mac, the page-drawing code was also tidied up; pages should look the same as before.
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
