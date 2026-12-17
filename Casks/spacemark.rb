cask "spacemark" do
  version "0.1.3"
  sha256 "e1de573ae0df3cfb75285561bca38e447fa72ac0bdbc24c7a614722d143de86b"

  url "https://github.com/philipsjordan/spacemark/releases/download/v#{version}/Spacemark-#{version}.zip"
  name "Spacemark"
  desc "Markdown preview (press Space in Finder) and editor"
  homepage "https://github.com/philipsjordan/spacemark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Spacemark.app"

  # Not notarised yet: without this, macOS would ask before the first open
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Spacemark.app"]
  end

  zap trash: [
    "~/Library/Containers/app.spacemark",
    "~/Library/Containers/app.spacemark.preview",
  ]
end
