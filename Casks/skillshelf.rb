cask "skillshelf" do
  version "1.4.0"
  sha256 "019f9f85879292547dfd2a887bf5dd7ca98ced3f1d7ca776bd45968deb6155f2"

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
