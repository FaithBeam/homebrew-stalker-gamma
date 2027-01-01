cask "stalker-gamma" do
  arch arm: "arm64", intel: "x64"

  version "1.54.0"
  sha256 arm:   "de4decd69079011d9b34011725c2e29a0680325cf61062d52262819d155f3ce6",
         intel: "49986ea39bb68135f4e36d17168a263a3a5bfd462fe554a84dd2fe86a4b653a2"

  url "https://github.com/FaithBeam/stalker-gamma-cli/releases/download/#{version}/stalker-gamma+mac.#{arch}.tar.gz"
  name "stalker-gamma"
  desc "Install Stalker GAMMA via CLI"
  homepage "https://github.com/FaithBeam/stalker-gamma-cli"

  binary "stalker-gamma"

  postflight_steps do
     on_macos do
       run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/"]
     end
  end
end
