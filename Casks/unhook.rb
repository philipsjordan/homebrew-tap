cask "unhook" do
  version "0.1.4"
  sha256 "4ba562c02fba312f551dc0e9dd3c80932a0a494a830cb63285ae56a4f8d01168"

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
