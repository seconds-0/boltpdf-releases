cask "boltpdf" do
  version "0.5.1"
  sha256 "1f07b375a36dee3f436ee1be15abd6025e8bc5453323ce04ef9362c444eac90b"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.1/BoltPDF-0.5.1-mac-arm64.dmg"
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
