cask "stalker-gamma" do
  arch arm: "arm64", intel: "x64"

  version "1.52.0"
  sha256 arm:   "24c60febd1b94eed6abd2a2dfc8c552cfc66c2e7816e3c8ebf8b8cba298ec7a7",
         intel: "ffb91de5a40e50cd2ff310788f0305ada677b1a63265f1d8f0fcfe16134c4456"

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
