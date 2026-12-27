cask "annot" do
  version "0.8.0"
  sha256 "ee1fa1af6e3ba99cedd03c01bb4930d69f44b793450c7bd2e961f50ac6633cc7"

  url "https://github.com/KLIXPERT-io/annot/releases/download/v#{version}/ANNOT-#{version}.zip"
  name "ANNOT"
  desc "Comment on anything on the screen"
  homepage "https://github.com/KLIXPERT-io/annot"

  livecheck do
    url "https://github.com/KLIXPERT-io/annot/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "ANNOT.app"

  uninstall quit: "io.klixpert.annot"

  zap trash: [
    "~/Library/Application Support/ANNOT",
    "~/Library/Caches/io.klixpert.annot",
    "~/Library/HTTPStorages/io.klixpert.annot",
    "~/Library/Preferences/io.klixpert.annot.plist",
  ]

  caveats <<~EOS
    ANNOT isn't notarized by Apple yet, so macOS blocks its first launch:
    open ANNOT, click Done, then choose "Open Anyway" in
    System Settings > Privacy & Security.
  EOS
end
