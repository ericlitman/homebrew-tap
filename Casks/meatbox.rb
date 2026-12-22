cask "meatbox" do
  version "0.1.7"
  sha256 "b32d427f242305661fe987e441148bde4c83a7747869cd6de6d1e35c5b8b880a"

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
