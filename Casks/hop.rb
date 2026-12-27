cask "hop" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/floscom/hop/releases/download/v#{version}/Hop-#{version}.zip"
  name "Hop"
  desc "Arc-style sidebar for Safari"
  homepage "https://github.com/floscom/hop"

  livecheck do
    url "https://github.com/floscom/hop/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Hop.app"

  uninstall quit: "dev.hop.Hop"

  zap trash: [
    "~/Library/Application Support/Hop",
    "~/Library/Caches/dev.hop.Hop",
    "~/Library/HTTPStorages/dev.hop.Hop",
    "~/Library/Preferences/dev.hop.Hop.plist",
  ]

  caveats <<~EOS
    Hop isn't notarized by Apple yet, so macOS blocks its first launch:
    open Hop, click Done, then choose "Open Anyway" in
    System Settings > Privacy & Security.
  EOS
end
