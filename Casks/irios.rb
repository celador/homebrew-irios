cask "irios" do
  version "1.0.4,161"
  sha256 "9b023c1a8aae1cc8c8c6f0661482e1630eeb17b82675ce0ec7a8789ba415e079"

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
