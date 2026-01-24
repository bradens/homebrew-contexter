cask "cue" do
  version "0.2.0"

  arch arm: "aarch64", intel: "x86_64"

  on_arm do
    sha256 "e0ff2a037931349b884acc130acbcd316d56337b80d60d343c8b111dd24a5749"
  end
  on_intel do
    sha256 "3a8d67a36c984a5aa5e135a91be942aa0daf4c787fad01ff7ccc7f2a4cac122b"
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
