cask "reallyfastpdf" do
  version "0.5.9"
  sha256 "29b1c9a8f25bfe802a81c8c0fc43fbc9d25014efaa1813b779418a8165b4da00"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.9/ReallyFastPDF-0.5.9-mac-arm64.dmg"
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
