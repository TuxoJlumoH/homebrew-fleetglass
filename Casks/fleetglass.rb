cask "fleetglass" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.2"
  sha256 arm:   "6bfdf555cf30d71874cccdbe4f183b64e79d1920fafe2b293521ec345502031e",
         intel: "b3ccaa46631a88e01b5b727baf01cf3825459c6a086d1b2bc30f49b5a8775611"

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
