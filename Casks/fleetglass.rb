cask "fleetglass" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.0"
  sha256 arm:   "414143e9801da61e0df4d16b1165d097c23c4ee5b52bb72dd7470428d13cb0e6",
         intel: "082ab5a728559384c12441148604cf64b477d736500209c1c236d4312a1b62f3"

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
