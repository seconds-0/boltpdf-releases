cask "reallyfastpdf" do
  version "0.5.6"
  sha256 "835c5a79964c4e729c61bed976ece45d36a9d1ed33b4901bc2f18fe3fbdaec70"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.6/ReallyFastPDF-0.5.6-mac-arm64.dmg"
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
