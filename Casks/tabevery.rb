cask "tabevery" do
  version "1.0.25"
  sha256 "da335630e44e8594c787049c1625b1451ce5cceba68bdcc477bb5ac5fb77d5d7"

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
