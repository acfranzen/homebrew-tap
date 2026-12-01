cask "skillshelf" do
  version "1.2.0"
  sha256 "8a3bc68aae9f193fcaf548eee05a06b711df723012892b264c1874ba97ac4313"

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
