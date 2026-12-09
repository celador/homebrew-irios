cask "irios" do
  version "1.0.4,185"
  sha256 "24871fd0ea83651570eb3d3dd899176d2b626e9b7ae1498ad03e953ae7bcaf9f"

  url "https://irios.cloud/mac/Irios-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Irios"
  name "Irios Desktop"
  desc "Simple open agent"
  homepage "https://irios.cloud/"

  livecheck do
    url "https://irios.cloud/mac/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Irios.app"

  zap trash: [
    "~/Library/Application Support/ai.elier.hermes.mac.direct",
    "~/Library/Caches/ai.elier.hermes.mac.direct",
    "~/Library/HTTPStorages/ai.elier.hermes.mac.direct",
    "~/Library/Preferences/ai.elier.hermes.mac.direct.plist",
    "~/Library/Saved Application State/ai.elier.hermes.mac.direct.savedState",
  ]
end
