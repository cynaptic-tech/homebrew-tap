cask "brink" do
  version "0.3.0,7"
  sha256 "fd5afbf84307d8ebf87a5724026200381064fc07f26af9d1fe1757241a2a8813"

  url "https://www.brinkbar.com/download/Brink-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Brink"
  desc "Notes and task lists in a panel at the edge of the screen"
  homepage "https://www.brinkbar.com/"

  livecheck do
    url "https://www.brinkbar.com/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Brink.app"

  uninstall quit: "tech.cynaptic.brink"

  # Not Brink's container (~/Library/Containers/tech.cynaptic.brink): it holds the user's
  # notes, and the App Store's Brink keeps them in the same place.
  zap trash: [
    "~/Library/Application Scripts/CU9523SW6L.tech.cynaptic.brink",
    "~/Library/Application Scripts/tech.cynaptic.brink",
  ]

  caveats <<~EOS
    Terminal tabs (Brink Pro) also need Brink Terminal Helper:
      brew install --cask cynaptic-tech/tap/brink-terminal-helper

    Uninstalling Brink leaves your notes on this Mac, even with --zap.
  EOS
end
