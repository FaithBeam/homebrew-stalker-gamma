cask "stalker-gamma-server" do
  arch arm: "arm64", intel: "x64"

  version "1.51.0"
  sha256 arm:   "b102fd8d99bb043facdb58131c4350349c3ef77488661d0c0c3d08e562f17d27",
         intel: "562e83b8e2a8bb7f73c99f22fa1e8f74d740b0a507dc9b81e1bcdc1e131fe4a3"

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
