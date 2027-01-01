cask "stalker-gamma" do
  arch arm: "arm64", intel: "x64"

  version "1.53.0"
  sha256 arm:   "9eca4198232d967f10eeeb6f07f8c73e974a6c9a3c917366e34524a7a03f79e1",
         intel: "d78e3e791d57ffed27349e895198b4ab77d4b633cec8df6ef20803f645581d88"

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
