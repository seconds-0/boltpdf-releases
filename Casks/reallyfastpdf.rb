cask "reallyfastpdf" do
  version "0.5.27"
  sha256 "d3d6b2c146b697872e9bbad303a741529eda036528081b43373faafb90f89692"

  url "https://github.com/seconds-0/reallyfastpdf-releases/releases/download/v0.5.27/ReallyFastPDF-0.5.27-mac-arm64.dmg"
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
