cask "stalker-gamma-server" do
  arch arm: "arm64", intel: "x64"

  version "1.52.0"
  sha256 arm:   "2298ed1a286c0873636e020521831ecac5eeba9985ed0472c62551724feffbab",
         intel: "5124a92ef7b53ee569e2c4795bcd4e020bb03a93276b25621d19671a24e43d89"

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
