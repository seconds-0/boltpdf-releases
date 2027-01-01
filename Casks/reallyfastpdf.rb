cask "reallyfastpdf" do
  version "0.5.28"
  sha256 "56d69a028c1cb424cfcc253d04126f419e07f25cbf4c1260675406505db215d2"

  url "https://github.com/seconds-0/reallyfastpdf-releases/releases/download/v0.5.28/ReallyFastPDF-0.5.28-mac-arm64.dmg"
  name "ReallyFastPDF"
  desc "Fast native PDF reader for large illustrated documents"
  homepage "https://reallyfastpdf.com/"

  auto_updates true
  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "ReallyFastPDF.app"

  zap trash: [
    "~/Library/Application Support/ReallyFastPDF",
    "~/Library/Caches/ReallyFastPDF",
  ]
end
