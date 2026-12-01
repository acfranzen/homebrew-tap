cask "skillshelf" do
  version "1.3.0"
  sha256 "a0715bc81f7e280165fb9fe4305fc1fae0b20c081e6d8c2cd0fb6efcec9e8e79"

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
