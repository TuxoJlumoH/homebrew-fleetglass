cask "fleetglass" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.1"
  sha256 arm:   "b0e0b5a4e4bad5f7bfa8474768e7e886a5ab5c99496633b9957d09400778da67",
         intel: "2111542bc3af8f9edfa1b04c71992faa2bf81a68228bff6fd04f121fbde5cd32"

  url "https://github.com/TuxoJlumoH/fleetglass/releases/download/v#{version}/Fleetglass_#{version}_#{arch}.dmg"
  name "Fleetglass"
  desc "Fast, keyboard-first, multi-cluster Kubernetes desktop client"
  homepage "https://github.com/TuxoJlumoH/fleetglass"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Fleetglass.app"

  zap trash: [
    "~/Library/Application Support/dev.fleetglass.Fleetglass",
    "~/Library/Caches/dev.fleetglass.Fleetglass",
    "~/Library/Preferences/dev.fleetglass.Fleetglass.plist",
    "~/Library/Saved Application State/dev.fleetglass.Fleetglass.savedState",
  ]

  caveats <<~EOS
    Fleetglass is not notarized by Apple. If macOS prevents opening it,
    right-click the app in Finder and choose Open, or run:
      xattr -d com.apple.quarantine /Applications/Fleetglass.app
  EOS
end
