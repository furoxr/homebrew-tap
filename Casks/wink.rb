cask "wink" do
  version "1.0.1"
  sha256 "661121120168aee0220ea33c2525b54187ceb2c1cb824cdd733e32a21d2f0a23"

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
