cask "cue" do
  version "0.1.0"
  sha256 :no_check

  arch arm: "aarch64", intel: "x86_64"

  url "https://github.com/bradens/cue/releases/download/v#{version}/Cue_#{version}_#{arch}.dmg"
  name "Cue"
  desc "menubar utility for fuzzy-finding files and inserting relative paths"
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
