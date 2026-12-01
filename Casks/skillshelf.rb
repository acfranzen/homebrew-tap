cask "skillshelf" do
  version "1.3.2"
  sha256 "5a463bc31d76b2561f7fdc2598f2f1761851601aa6fc249f76315b2b559768b2"

  url "https://github.com/acfranzen/skillshelf/releases/download/v#{version}/SkillShelf-v#{version}.zip"
  name "SkillShelf"
  desc "Menu bar app, Spotlight launcher, and CLI for managing AI agent skills"
  homepage "https://github.com/acfranzen/skillshelf"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "SkillShelf.app"
  binary "#{appdir}/SkillShelf.app/Contents/Resources/bin/skillshelf"

  zap trash: [
    "~/Library/Preferences/com.skillemetry.skillshelf.plist",
  ]
end
