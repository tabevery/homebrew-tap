cask "tabevery" do
  version "1.0.27"
  sha256 "448b57d2b56a172da613791f3e39d5b69cf415d0bcfd5031ad3a5ffd5d7b97d0"

  url "https://tabevery.com/dl/TabEvery-#{version}.dmg"
  name "TabEvery"
  desc "Tabs, tiling and a window switcher for windows from any app"
  homepage "https://tabevery.com/"

  livecheck do
    url "https://tabevery.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "TabEvery.app"

  uninstall quit: "kr.aide.tabevery"

  zap trash: [
    "~/Library/Application Support/TabEvery",
    "~/Library/Caches/kr.aide.tabevery",
    "~/Library/HTTPStorages/kr.aide.tabevery",
    "~/Library/Logs/TabEvery",
    "~/Library/Preferences/kr.aide.tabevery.plist",
  ]
end
