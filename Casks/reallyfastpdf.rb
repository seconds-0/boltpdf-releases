cask "reallyfastpdf" do
  version "0.5.16"
  sha256 "585f96633ab039fafb1fbf2ea9f86c23502f93e8334dc9f468e698e43486a768"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.16/ReallyFastPDF-0.5.16-mac-arm64.dmg"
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
