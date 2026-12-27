cask "reallyfastpdf" do
  version "0.5.19"
  sha256 "602248a42151f691c6ec7ce4536f994cd54f053ba2d7421a457afa6231f4e4d9"

  url "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.5.19/ReallyFastPDF-0.5.19-mac-arm64.dmg"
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
