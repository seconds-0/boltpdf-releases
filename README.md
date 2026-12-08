# BoltPDF Releases

Download the latest macOS, Windows & Android builds cleanly from the web page:

👉 **https://seconds-0.github.io/boltpdf-releases/**

- **Latest version:** `v0.4.7` (build `309`)
- **Release notes:** Windows hardening (v0.4.7): fixed WM_SIZE mutex deadlock on window resize/maximize, fixed D3D11 ResizeBuffers COM refcount & DirectComposition premultiplied alpha + multithreading, made idle rendering event-driven (0% GPU on static pages, instant wakeup on tile upload), and broadened x64 C++ baseline to SSE4.2.
- **macOS auto-update feed:** `https://raw.githubusercontent.com/seconds-0/boltpdf-releases/main/latest.json`
- **Windows auto-update feed:** `https://raw.githubusercontent.com/seconds-0/boltpdf-releases/main/win-latest.json`
- **Android auto-update feed:** `https://raw.githubusercontent.com/seconds-0/boltpdf-releases/main/android-latest.json`

## 1-Line macOS Installer (optional)

```sh
curl -fsSL https://raw.githubusercontent.com/seconds-0/boltpdf-releases/main/install.sh | sh
```
