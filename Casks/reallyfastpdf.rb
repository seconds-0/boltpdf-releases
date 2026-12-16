cask "reallyfastpdf" do
  version "0.5.4"
  sha256 "289470ceba95706680067edc683695cf34cfe83ab79a882c7bcd0ba2a7ac1312"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.4/ReallyFastPDF-0.5.4-mac-arm64.dmg"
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
