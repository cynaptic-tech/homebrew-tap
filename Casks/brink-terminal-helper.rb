cask "brink-terminal-helper" do
  version "0.1.0,3"
  sha256 "74e09b1a2bbef10608454c45bf1585da902ccee57b7a01baaf999c10f1590bec"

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
