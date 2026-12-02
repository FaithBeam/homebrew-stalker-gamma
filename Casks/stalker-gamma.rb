cask "stalker-gamma" do
  arch arm: "arm64", intel: "x64"

  version "1.48.0"
  sha256 arm:   "1660e913d1aa319e43a14f285c8390316ac529e37510ce9bdf62e0e7278ca35d",
         intel: "948e11969c492c59911fdcf7e7c9f67cb631f98fe03881b83afddc655fdc02ae"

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
