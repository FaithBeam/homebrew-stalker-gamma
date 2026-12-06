cask "stalker-gamma-server" do
  arch arm: "arm64", intel: "x64"

  version "1.50.0"
  sha256 arm:   "4a727857bb86e8f143f514351628ca982d2f6f7f5d6ab7531aaae8bfcdd00c80",
         intel: "3ddea544713fa117ab7bfbbf5748f41d7d8de489580c1e52e97fd17ad2010137"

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
