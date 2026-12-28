cask "reallyfastpdf" do
  version "0.5.25"
  sha256 "e3e8364e283eea9d0369144e1c7686b74cd8c536ced89ef394406b51e50bf380"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.25/ReallyFastPDF-0.5.25-mac-arm64.dmg"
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
