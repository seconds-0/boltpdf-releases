cask "reallyfastpdf" do
  version "0.5.13"
  sha256 "aea6c497251967661045890dd7a5d77fe8284ba32ac70c36be17c220e7f66651"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.13/ReallyFastPDF-0.5.13-mac-arm64.dmg"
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
