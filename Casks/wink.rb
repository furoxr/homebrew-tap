cask "wink" do
  version "1.2.0"
  sha256 "32534a4313d885cf9e23aab2aa39c910ad260ba4c24fe52e9910dc6b8e41199a"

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
