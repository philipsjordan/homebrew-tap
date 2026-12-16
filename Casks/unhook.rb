cask "unhook" do
  version "0.1.0"
  sha256 "ae1b083836cc7f52a73f593e693c9bf8b532f8e5d71ffb2c4f70e4651393b83d"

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
