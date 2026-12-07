cask "irios" do
  version "1.0.4,172"
  sha256 "5bdadfe5deb0966f2e1f3a935ff4d11df8639e05582c6a648f3bb126de098910"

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
