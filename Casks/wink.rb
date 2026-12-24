cask "wink" do
  version "1.3.0"
  sha256 "3bbf3e8af0ae15211214a76455e3e6bc3f15a219f2c8d12b45a54b125b5791fb"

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
