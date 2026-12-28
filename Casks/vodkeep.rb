cask "vodkeep" do
  arch arm: "arm64", intel: "x64"

  version "1.0.7"
  sha256 arm:   "103d73e6e83895aaa3a432c2e4e87762999f42ea7b228721d8cabade618c9f37",
         intel: "d29a0556bc023fb4e04a31fcee805bc8c8d6de17a4925c3d2d2d54ca7b3b8984"

  url "https://r2.vodkeep.com/vodkeep/releases/vodkeep-#{version}-#{arch}.dmg"
  name "VodKeep"
  desc "Automatic live stream recorder with local MP4 and synced ASS chat subtitles"
  homepage "https://www.vodkeep.com/"

  livecheck do
    url "https://r2.vodkeep.com/vodkeep/updates/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "VodKeep.app"

  zap trash: [
    "~/Library/Application Support/vodkeep",
    "~/Library/Logs/vodkeep",
    "~/Library/Preferences/com.vodkeep.app.plist",
  ]
end
