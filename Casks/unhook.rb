cask "unhook" do
  version "0.1.3"
  sha256 "c3421a22ee62887050f12a313f4e3098adc0d2f708c4da0c582b9e39f778a2ab"

  url "https://github.com/philipsjordan/unhook/releases/download/v#{version}/Unhook-#{version}.zip"
  name "Unhook"
  desc "Menu bar app that removes tracking from links you copy"
  homepage "https://github.com/philipsjordan/unhook"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Unhook.app"

  # Not notarised yet: without this, macOS would ask before the first open
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Unhook.app"]
  end

  uninstall quit: "com.jordanphilips.unhook"

  zap trash: "~/Library/Preferences/com.jordanphilips.unhook.plist"
end
