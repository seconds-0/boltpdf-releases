# BoltPDF Releases

Download the latest macOS, Windows & Android builds cleanly from the web page:

👉 **https://seconds-0.github.io/boltpdf-releases/**

- **Latest version:** `v0.5.3` (build `315`)
- **Release notes:** Android: big books open much faster. A 98 MB book that took about 11 seconds to open for the first time now takes about half a second on an emulated phone. While a book opens you see a charging bolt with a percentage and the time left, and you can cancel. Updating takes one tap from the next update on: the button always gets the newest version, continues by itself after you allow installs, and Android no longer asks you to confirm. If the app closes during an update, open it again. The Mac and Windows apps are unchanged.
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
