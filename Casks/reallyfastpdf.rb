cask "reallyfastpdf" do
  version "0.5.23"
  sha256 "2f919462c31bbde336f50ab32570f39f9af1a39f36f0b8c0b308977ca7c0e0d1"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.23/ReallyFastPDF-0.5.23-mac-arm64.dmg"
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
