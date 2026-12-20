# ReallyFastPDF Releases

Download the latest macOS, Windows & Android builds cleanly from the web page:

👉 **https://reallyfastpdf.com/**

- **Latest version:** `v0.5.11` (build `323`)
- **Release notes:** Mac: your windows, tabs and split panes come back when you reopen the app. A PDF changed by another program updates in place, on the same page. Unsaved edits are kept if the app quits or crashes, and can be applied to a newer version of the file. Copy works across pages and columns, as a table, or by dragging a box, and Look Up works. Night mode can keep pictures in their own colours, and there is a sepia tint. VoiceOver can read the page. Two-page view follows right-to-left books. Saving a copy is safer and never writes over the original. Folder search no longer loses letters while you type. Windows: your last session comes back, and a changed PDF updates in place. Split view panes work on their own. Search by phrase, by all words or by pattern. Copy across pages, by box or as a table. Night mode can keep photos in colour, with a sepia tint. Screen readers can read the page. Saved copies are checked before and after they are written. Android: search uses less memory on large books. Copied text comes out as clean paragraphs and can be sent to other apps. TalkBack can read the page. Two-page view follows the book's reading direction. Signed and filled copies are checked before you save them.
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
