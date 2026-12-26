cask "reallyfastpdf" do
  version "0.5.15"
  sha256 "9d8289417f55ee2f2b50a4a31ba30cc885bb3ad22a1de1cef2c52c0bac657b60"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.15/ReallyFastPDF-0.5.15-mac-arm64.dmg"
  name "ReallyFastPDF"
  desc "Fast native PDF reader for large illustrated documents"
  homepage "https://reallyfastpdf.com/"

  auto_updates true
  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "ReallyFastPDF.app"

  zap trash: [
    "~/Library/Application Support/BoltPDF",
    "~/Library/Caches/BoltPDF",
  ]
end
