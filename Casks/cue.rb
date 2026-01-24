cask "cue" do
  version "0.2.1"

  arch arm: "aarch64", intel: "x86_64"

  on_arm do
    sha256 "553e0d4e17a3d4707bc516c5e7a2e086451b6e05a82e46fdb85d29a98e8c5a3f"
  end
  on_intel do
    sha256 "22024f74327613fadf9b12c0c5c76383bc1719ba9d681b708e1a2b6b80408e7b"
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
