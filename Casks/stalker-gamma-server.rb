cask "stalker-gamma-server" do
  arch arm: "arm64", intel: "x64"

  version "1.49.0"
  sha256 arm:   "2ba129fb32139b7ebb2dcb74a1d408caf6c3b3e7fa3e5c1c07b9d209aa68c679",
         intel: "e21b72c9ffd26a7cc9fa0aa541e00b726ce13132a21ddfac7a1931e060608090"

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
