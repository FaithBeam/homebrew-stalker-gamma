cask "stalker-gamma-server" do
  arch arm: "arm64", intel: "x64"

  version "1.53.0"
  sha256 arm:   "4f7b63be02b13299828c87844352c831f4ae59e54da97577ebdbbd55f7e02d69",
         intel: "bc528f0e8e1ffe41413b6b16aa13f42329df000edccb9a4df9488e241205df3e"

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
