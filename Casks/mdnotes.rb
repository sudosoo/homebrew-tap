cask "mdnotes" do
  version "0.2"
  sha256 "ba277b8a6b7d6ac74a9bb84dad072e203bce30c4bfe45b7c5fef6556bb300da5"

  url "https://github.com/sudosoo/mdnotes/releases/download/v#{version}/mdNotes-#{version}.dmg"
  name "mdNotes"
  desc "Markdown shortcuts, slash commands and search for Apple Notes"
  homepage "https://mdnotes.veryveryhotdog.com"

  livecheck do
    url "https://raw.githubusercontent.com/sudosoo/mdnotes/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "mdNotes.app"

  uninstall quit: "com.veryveryhotdog.mdnotes"

  zap trash: [
    "~/Library/Application Support/mdNotes",
    "~/Library/Preferences/com.veryveryhotdog.mdnotes.plist",
  ]
end
