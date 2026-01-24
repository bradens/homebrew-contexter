cask "cue" do
  version "0.2.3"

  arch arm: "aarch64", intel: "x86_64"

  on_arm do
    sha256 "cdf64ebc17fedb0b365146df92caebfc22db13ccf73322fe57fe6b75ac5c3f9d"
  end
  on_intel do
    sha256 "379156fa3f69b85ce1dbd7ec91479335bcb3d2d6701bf1803cf251c29a79bd94"
  end

  url "https://github.com/bradens/cue/releases/download/v#{version}/Cue_#{version}_#{arch}.dmg"
  name "Cue"
  desc "macOS menubar utility for fuzzy-finding files and inserting relative paths"
  homepage "https://github.com/bradens/cue"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :catalina"

  app "Cue.app"

  zap trash: [
    "~/Library/Application Support/com.cue.app",
    "~/Library/Caches/com.cue.app",
    "~/Library/Preferences/com.cue.app.plist",
    "~/Library/Saved Application State/com.cue.app.savedState",
  ]
end
