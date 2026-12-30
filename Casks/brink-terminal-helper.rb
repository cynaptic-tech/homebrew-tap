cask "brink-terminal-helper" do
  version "1.0.0,11"
  sha256 "81fcb607bbb9ab41843798a92889588fbd9483b7a299a0bde5e6a03cbf6129ef"

  url "https://www.brinkbar.com/downloads/Brink-Terminal-Helper-#{version.csv.first}-#{version.csv.second}.zip"
  name "Brink Terminal Helper"
  desc "Runs the shells for terminal tabs in Brink"
  homepage "https://www.brinkbar.com/terminal-helper/"

  livecheck do
    url "https://www.brinkbar.com/terminal-helper/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Brink Terminal Helper.app"

  # The launch agent the helper registers when it's opened. Brink opens the helper again when a
  # terminal tab finds no agent, so an upgrade or reinstall needs nothing from the user.
  uninstall launchctl: "tech.cynaptic.brink.terminal-helper"

  zap trash: [
    "~/Library/Caches/tech.cynaptic.brink.terminal-helper",
    "~/Library/HTTPStorages/tech.cynaptic.brink.terminal-helper",
    "~/Library/Preferences/tech.cynaptic.brink.terminal-helper.plist",
  ]
end
