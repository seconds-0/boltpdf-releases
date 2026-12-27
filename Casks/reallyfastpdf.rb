cask "reallyfastpdf" do
  version "0.5.24"
  sha256 "ad7da5b873a12fe3313bfce2143be5e48d7dcdba054716c4ecb66fc379c53304"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.24/ReallyFastPDF-0.5.24-mac-arm64.dmg"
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
