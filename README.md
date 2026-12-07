# BoltPDF for macOS

Ultra-fast native Metal PDF reader for Apple Silicon Macs (M1+, macOS 15.0+).

## Install (1-line, recommended)

Run in Terminal:

```sh
curl -fsSL https://raw.githubusercontent.com/seconds-0/boltpdf-releases/main/install.sh | sh
```

This downloads the latest release, verifies its SHA-256 checksum, installs `/Applications/BoltPDF.app`, and opens it. Future updates happen right inside BoltPDF with one click (**BoltPDF → Check for Updates…** or the **Update** button on the Welcome screen).

## Manual Download (.dmg)

Grab the latest `.dmg` from [Releases](https://github.com/seconds-0/boltpdf-releases/releases/latest), drag `BoltPDF.app` to `Applications`, and if macOS Gatekeeper warns on first launch (unsigned preview build), run:

```sh
xattr -dr com.apple.quarantine /Applications/BoltPDF.app
```
