cask "stalker-gamma-server" do
  arch arm: "arm64", intel: "x64"

  version "1.48.0"
  sha256 arm:   "b44f67df9ebe4099920b574538e3749cc17c60405dbe9ef18cfdf111ffcdefb3",
         intel: "bb60dbdc71bb138ff85af5364e3d57e0b6ffc99fb66f37574e61543ee3252ad7"

  url "https://github.com/FaithBeam/stalker-gamma-cli/releases/download/#{version}/stalker-gamma-server+mac.#{arch}.tar.gz"
  name "stalker-gamma-server"
  desc "Companion server for stalker-gamma-cli"
  homepage "https://github.com/FaithBeam/stalker-gamma-cli"

  binary "stalker-gamma-server"

  postflight_steps do
     on_macos do
       run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/"]
     end
  end
end
