cask "reallyfastpdf" do
  version "0.5.10"
  sha256 "b5edbf913c42e0df0385e083f8f28cafdb71d06a793737656110cf80cfc7c6da"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.10/ReallyFastPDF-0.5.10-mac-arm64.dmg"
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
