cask "stalker-gamma" do
  arch arm: "arm64", intel: "x64"

  version "1.54.1"
  sha256 arm:   "0b6c1ed53087aa289711985c97d2eb876c564ffa7e8df575eb99bba41a33aaba",
         intel: "8111dfdc90a366ca0c579aba04c706846700b1801453b9d5aee54387fb131394"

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
