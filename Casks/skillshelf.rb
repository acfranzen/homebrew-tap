cask "skillshelf" do
  version "1.4.1"
  sha256 "212d7f1067532368f69d18f77fa06d9cd52f2dcd4ac80b99efac2edff816b827"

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
