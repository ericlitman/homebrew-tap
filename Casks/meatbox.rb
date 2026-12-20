cask "meatbox" do
  version "0.1.2"
  sha256 "260d86e9abb74255d492c74c20f6944226af7bd09285b9b24ec273416e2dd1b8"

  url "https://github.com/ericlitman/meatbox/releases/download/v#{version}/Meatbox.dmg"
  name "Meatbox"
  desc "Inbox for answering decisions from your AI agents"
  homepage "https://github.com/ericlitman/meatbox"

  depends_on macos: :sequoia

  app "Meatbox.app"
  binary "#{appdir}/Meatbox.app/Contents/Helpers/meatbox"

  zap trash: [
    "~/.local/share/meatbox",
    "~/Library/Application Support/Meatbox",
    "~/Library/Preferences/app.meatbox.mac.plist",
  ]
end
