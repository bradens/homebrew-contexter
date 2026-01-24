cask "cue" do
  version "0.2.2"

  arch arm: "aarch64", intel: "x86_64"

  on_arm do
    sha256 "7ca7b0ad4cd86a005da254b405e089da27cfca48caee0a80786924111d49ec2b"
  end
  on_intel do
    sha256 "9382862244d43606ca9a412a5050f2eb31b05b56b254553506753215f1155316"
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
