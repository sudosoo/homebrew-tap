cask "mdnotes" do
  version "0.1"
  sha256 "3dfa05950cd94e1adc8b648a551bd90414e73225d54c56665048d0a9d88c54e7"

  url "https://github.com/sudosoo/mdnotes/releases/download/v#{version}/mdNotes-#{version}.dmg"
  name "mdNotes"
  desc "Markdown shortcuts, slash commands and search for Apple Notes"
  homepage "https://github.com/sudosoo/mdnotes"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "mdNotes.app"

  uninstall quit: "com.veryveryhotdog.mdnotes"

  zap trash: [
    "~/Library/Application Support/mdNotes",
    "~/Library/Preferences/com.veryveryhotdog.mdnotes.plist",
  ]
end
