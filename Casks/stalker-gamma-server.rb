cask "stalker-gamma-server" do
  arch arm: "arm64", intel: "x64"

  version "1.54.1"
  sha256 arm:   "62aa53f8be1ee68cf8636f721d7f97a4cf1d3c581fb17f5bda11e5f1c762098f",
         intel: "ab1ca91669e54637a2e9c819c16e07bbb94dfdb841282118d42d3ef94c4a9967"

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
