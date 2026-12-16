cask "reallyfastpdf" do
  version "0.5.7"
  sha256 "f4335d2738898d2920e06867189667d2502fa0df5b10696887bd940d7aa44d24"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.7/ReallyFastPDF-0.5.7-mac-arm64.dmg"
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
