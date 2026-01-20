cask "contexter" do
  version "0.1.0"
  sha256 "REPLACE_WITH_SHA256"

  arch arm: "aarch64", intel: "x86_64"

  url "https://github.com/bradens/contexter/releases/download/v#{version}/Contexter_#{version}_#{arch}.dmg"
  name "Contexter"
  desc "menubar utility for fuzzy-finding files and inserting relative paths"
  homepage "https://github.com/bradens/contexter"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :catalina"

  app "Contexter.app"

  zap trash: [
    "~/Library/Application Support/com.contexter.contexter",
    "~/Library/Caches/com.contexter.contexter",
    "~/Library/Preferences/com.contexter.contexter.plist",
    "~/Library/Saved Application State/com.contexter.contexter.savedState",
  ]
end
