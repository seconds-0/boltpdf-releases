cask "boltpdf" do
  version "0.5.0"
  sha256 "0a70abd523bc45bed30979adfcca87982428f227251421d6dc85a53953f183f9"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.0/BoltPDF-0.5.0-mac-arm64.dmg"
  name "BoltPDF"
  desc "Fast native PDF reader for large illustrated documents"
  homepage "https://seconds-0.github.io/boltpdf-releases/"

  auto_updates true
  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "BoltPDF.app"

  zap trash: [
    "~/Library/Application Support/BoltPDF",
    "~/Library/Caches/BoltPDF",
  ]
end
