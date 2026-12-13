cask "stalker-gamma" do
  arch arm: "arm64", intel: "x64"

  version "1.51.0"
  sha256 arm:   "d5f22cf87a1d2736e5e52f6b8abd675d06aa55a409eef76adc31d9845f4e8698",
         intel: "93b500ac9a441ffcb69f76d4e81ddb725bbdfc83501e1366b586df4845a1fa5a"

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
