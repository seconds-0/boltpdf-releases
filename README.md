# ReallyFastPDF Releases

Download the latest macOS, Windows & Android builds cleanly from the web page:

👉 **https://reallyfastpdf.com/**

- **Latest version:** `v0.5.12` (build `324`)
- **Release notes:** Windows: the search and bookmark filter fields now look and act like fields you can click, Ctrl+F jumps to search, the middle button drags the page or starts autoscroll, edits you keep can be saved after the file changes on disk, and shutdown and updates are steadier. Mac: restoring many tabs opens them only when you look at them, using much less memory; Reopen Last Session; middle-button drag; night mode leaves see-through images alone. Android: Sign & Fill drafts survive restarts, and Ctrl+F on a keyboard opens search. All: pinch zoom no longer drifts.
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
