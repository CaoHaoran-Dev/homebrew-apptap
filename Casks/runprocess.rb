cask "runprocess" do
  version "3.6.2"
  sha256 "831fcc7e015a2ed2e7ff183db7037952e4984218cca324b7150092a46940dfa3"

  url "https://github.com/CaoHaoran-Dev/RunProcess/releases/download/v3.6.2/RunProcess-3.6.2.zip
  name "RunProcess"
  desc "A Spotlight-style command launcher for macOS"
  homepage "https://github.com/CaoHaoran-Dev/RunProcess"

  app "RunProcess.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "/Applications/RunProcess.app"]
  end
end