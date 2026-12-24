cask "tabevery" do
  version "1.0.28"
  sha256 "b44798718c10276c487227edb0b74364f0d147d66c1bde5838c32ec992d412ad"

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
