cask "stalker-gamma" do
  arch arm: "arm64", intel: "x64"

  version "1.49.0"
  sha256 arm:   "eb3f1f32bf16d209c6a42b9a64da77fa55cfc09caa6fcb3d845a056915762571",
         intel: "6ab7fc39831c65daed320003532eac18defca35b7655de94e3f4fc1e28448f1d"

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
