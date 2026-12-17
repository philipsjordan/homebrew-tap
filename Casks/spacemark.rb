cask "spacemark" do
  version "0.1.2"
  sha256 "31d2242ca54dc908b14f321774a0ff205b9693f1ecfc52c4d775ae7f0a746791"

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
