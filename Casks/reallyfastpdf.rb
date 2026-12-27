cask "reallyfastpdf" do
  version "0.5.20"
  sha256 "f9edef79dde08ecfb341b7c4c6f5ba08642b63834b0115aad83d8370726c39cb"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.20/ReallyFastPDF-0.5.20-mac-arm64.dmg"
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
