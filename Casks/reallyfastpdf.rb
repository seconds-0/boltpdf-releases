cask "reallyfastpdf" do
  version "0.5.21"
  sha256 "53ffc1c5cc2bea38988ce39f9a55cadfb168c51ac96bfbc3b2ba63ff90e9a5dd"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.21/ReallyFastPDF-0.5.21-mac-arm64.dmg"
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
