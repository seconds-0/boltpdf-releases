cask "reallyfastpdf" do
  version "0.5.8"
  sha256 "b762e1b48285ef9617f3a947f03758f921baa2fc007b0ebf5a34bb19d9299264"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.8/ReallyFastPDF-0.5.8-mac-arm64.dmg"
  name "ReallyFastPDF"
  desc "Fast native PDF reader for large illustrated documents"
  homepage "https://reallyfastpdf.com/"

  auto_updates true
  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "BoltPDF.app"

  zap trash: [
    "~/Library/Application Support/BoltPDF",
    "~/Library/Caches/BoltPDF",
  ]
end
