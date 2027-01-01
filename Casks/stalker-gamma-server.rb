cask "stalker-gamma-server" do
  arch arm: "arm64", intel: "x64"

  version "1.54.0"
  sha256 arm:   "9a348fb98784767e16cd243795a65243d946a51c0adb1f7d7fb11f862dd1bdf2",
         intel: "1c6eda351be72a4039621e131c14ff2ebad25fdd164b32d36017890de87e348e"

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
