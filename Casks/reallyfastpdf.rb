cask "reallyfastpdf" do
  version "0.5.14"
  sha256 "415209bcdf9784f54113fb05ade8e20d0fc2769f315c435d0faf0c40d7a64176"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.14/ReallyFastPDF-0.5.14-mac-arm64.dmg"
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
