# frozen_string_literal: true

cask "meatbox" do
  version "0.1.10"
  sha256 "bd7b4f9c6d51c31d3ad7be5ba5cd36e2f1998bf34920229eace8eedb334c8bd3"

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
