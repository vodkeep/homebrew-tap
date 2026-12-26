cask "vodkeep" do
  arch arm: "arm64", intel: "x64"

  version "1.0.5"
  sha256 arm:   "415257677206e9557db6f13b8ccc8472d0197b22f365f44e0032800b5c8a9c7c",
         intel: "bdf15ce491c74d4898d1d535209501abcf7047a8abbe3b06d6ea3f21e4128"

  url "https://r2.vodkeep.com/vodkeep/updates/vodkeep-#{version}-#{arch}.dmg"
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
