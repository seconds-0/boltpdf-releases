cask "reallyfastpdf" do
  version "0.5.22"
  sha256 "b8344c132802cae16f55d4e6224079d6cc250b0108bc2cce02b90b9d861a0a2b"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.22/ReallyFastPDF-0.5.22-mac-arm64.dmg"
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
