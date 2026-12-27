cask "reach" do
  version "0.1.2"
  # Replace with the release DMG sha256 once omacom/reach publishes its first
  # macOS DMG release tag (Reach-<version>-macos-arm64.dmg).
  sha256 :no_check

  url "https://github.com/omacom/reach/releases/download/v#{version}/Reach-#{version}-macos-arm64.dmg"
  name "Reach"
  desc "Share one keyboard, mouse, and clipboard across your machines"
  homepage "https://github.com/omacom/reach"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Reach.app"
  binary "#{appdir}/Reach.app/Contents/MacOS/reach"

  uninstall launchctl: "org.omarchy.reach"

  zap trash: [
    "~/.config/reach",
    "~/Library/Caches/org.omarchy.reach",
    "~/Library/LaunchAgents/org.omarchy.reach.plist",
    "~/Library/Logs/Reach",
  ]

  caveats <<~EOS
    First-time macOS setup:
      1. Grant Accessibility and Input Monitoring permissions:
           reach permissions
         Enable Reach.app (or your terminal) in System Settings -> Privacy & Security.
      2. Join your Omarchy machine's Circle:
           reach join <user@omarchy-host>
      3. Arrange your screens left to right:
           reach arrange <this-mac> <omarchy-machine>
      4. Verify and start Reach at login:
           reach check
           reach service install
  EOS
end
