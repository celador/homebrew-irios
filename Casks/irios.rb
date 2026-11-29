cask "irios" do
  version "1.0.2,129"
  sha256 "b6cd68ad28bb1e272ef814e39b430f00a7de6fed03e980e998fa4805b307a4ec"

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
  depends_on macos: ">= :tahoe"

  app "Irios.app"

  zap trash: [
    "~/Library/Application Support/ai.elier.hermes.mac.direct",
    "~/Library/Caches/ai.elier.hermes.mac.direct",
    "~/Library/HTTPStorages/ai.elier.hermes.mac.direct",
    "~/Library/Preferences/ai.elier.hermes.mac.direct.plist",
    "~/Library/Saved Application State/ai.elier.hermes.mac.direct.savedState",
  ]
end
