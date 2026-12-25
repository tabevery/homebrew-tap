cask "tabevery" do
  version "1.0.29"
  sha256 "a7dc76142facb671a239a83a0f6cb761311c14c9be29dce7f715c56f15da4ab1"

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
