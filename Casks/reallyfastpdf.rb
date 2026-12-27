cask "reallyfastpdf" do
  version "0.5.17"
  sha256 "60c681164e14017d795fd014b214b5b63a645e6fea4160ecefc457770ab7e4e4"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.17/ReallyFastPDF-0.5.17-mac-arm64.dmg"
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
