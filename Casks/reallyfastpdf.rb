cask "reallyfastpdf" do
  version "0.5.26"
  sha256 "e25b51ba5a62c552f3e3c289e352f4b12e2654d9ac49f51dca30540146a7c910"

  url "https://github.com/seconds-0/reallyfastpdf-releases/releases/download/v0.5.26/ReallyFastPDF-0.5.26-mac-arm64.dmg"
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
