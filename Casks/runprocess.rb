cask "runprocess" do
  version "3.6.0"
  sha256 "e9e7136835f9af420a12ef6927e820d20b2021d5031ecc3937703918b9a8aefc"

  url "https://github.com/CaoHaoran-Dev/RunProcess/releases/download/v3.6.0/RunProcess-3.6.0.zip"
  name "RunProcess"
  desc "A Spotlight-style command launcher for macOS"
  homepage "https://github.com/CaoHaoran-Dev/RunProcess"

  app "RunProcess.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "/Applications/RunProcess.app"]
  end
end