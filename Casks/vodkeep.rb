cask "vodkeep" do
  arch arm: "arm64", intel: "x64"

  version "1.0.6"
  sha256 arm:   "5b7cde49036a5f4968df737b5ba8a557574d0fb9e10898ae7300b12a734db410",
         intel: "7333fd342ed7544b5d6620798aeddd628a4293f0f5902ae11337ae8a3e125b27"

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
