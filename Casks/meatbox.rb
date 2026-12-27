# frozen_string_literal: true

cask "meatbox" do
  version "0.2.1"
  sha256 "fe5f77cbb85a0a1069caf8a286af46f191f1c5c77c73f5ad76095b4aa0fc8b3d"

  url "https://github.com/ericlitman/meatbox/releases/download/v#{version}/Meatbox.dmg"
  name "Meatbox"
  desc "Inbox for answering decisions from your AI agents"
  homepage "https://github.com/ericlitman/meatbox"

  auto_updates true
  depends_on macos: :sequoia

  app "Meatbox.app"
  binary "#{appdir}/Meatbox.app/Contents/Helpers/meatbox"

  zap trash: [
    "~/.local/share/meatbox",
    "~/Library/Application Support/Meatbox",
    "~/Library/Preferences/app.meatbox.mac.plist",
  ]
end
