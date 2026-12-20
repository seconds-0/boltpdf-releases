cask "reallyfastpdf" do
  version "0.5.11"
  sha256 "19fe514050fb66089b56801b89e5fae85ee4185c963f0fa9f12bd1e4ea35b1f1"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.11/ReallyFastPDF-0.5.11-mac-arm64.dmg"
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
