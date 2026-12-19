cask "wink" do
  version "1.0.2"
  sha256 "b4c3061255ff9277324ec6a370bcad5c2f05f2f6aeefb146df165587671383f1"

  url "https://runwink.link/downloads/Wink-#{version}-arm64.dmg"
  name "Wink"
  desc "Keyboard-driven window switcher"
  homepage "https://runwink.link/"

  livecheck do
    url "https://runwink.link/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Wink.app"

  uninstall quit: "com.nada.wink"

  zap trash: [
    "~/.config/wink",
    "~/Library/Application Support/Wink",
    "~/Library/Caches/com.nada.wink",
    "~/Library/HTTPStorages/com.nada.wink",
    "~/Library/Preferences/com.nada.wink.plist",
  ]
end
