# frozen_string_literal: true

cask "meatbox" do
  version "0.2.2"
  sha256 "e8e6a029239934f9dba8c0f4052ea5c0be0ef9df2f5741d89e8cac7f5018ac13"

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
