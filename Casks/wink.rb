cask "wink" do
  version "1.1.1"
  sha256 "e89438d302963e31abe6bec63621a973d43b2be01056af7613905fd6cba99bb2"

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
