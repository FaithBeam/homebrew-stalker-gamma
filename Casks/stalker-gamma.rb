cask "stalker-gamma" do
  arch arm: "arm64", intel: "x64"

  version "1.50.0"
  sha256 arm:   "6e9cde9ef6af30517454559c943a67309ebf00d4be161ed296bc6d52946e3120",
         intel: "88130f2068688f35f7bf939486eb7dd5a253ab192a733cd4109d38275381cb6c"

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
