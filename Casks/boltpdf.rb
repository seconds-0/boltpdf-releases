cask "boltpdf" do
  version "0.5.2"
  sha256 "3187b8e1da43271c3016c31237aaf67324748b7b1efcbd1f6a04752706f05041"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.2/BoltPDF-0.5.2-mac-arm64.dmg"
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
