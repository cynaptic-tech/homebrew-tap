cask "brink-terminal-helper" do
  version "0.2.0,6"
  sha256 "50366635d59dd5d8ee80af3acfb0142051cfa3717782c7421e5afbfa32a32860"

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
