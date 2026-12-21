cask "reallyfastpdf" do
  version "0.5.12"
  sha256 "77b6fbbd4d7ada00aaf8ff12a25b138c8473b1466f96d99c3ccb9925cf5700c7"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.12/ReallyFastPDF-0.5.12-mac-arm64.dmg"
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
