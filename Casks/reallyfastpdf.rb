cask "reallyfastpdf" do
  version "0.5.18"
  sha256 "4cada9b3f860b81c2919772a3f5eba2d56fbfb298a000fb62908bf72afb0edcb"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.18/ReallyFastPDF-0.5.18-mac-arm64.dmg"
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
