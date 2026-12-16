cask "unhook" do
  version "0.1.1"
  sha256 "a6a5c2a8cfd80c45fff72f83e5091b51c3b57a09d5ab1a0621c2c5f70d196d22"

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
