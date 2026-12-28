cask "tabevery" do
  version "1.0.32"
  sha256 "4f57d53bfdd16c6f4606b4ee8c62fb7ea515bc4386a2ecd3216bcef49888cd53"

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
