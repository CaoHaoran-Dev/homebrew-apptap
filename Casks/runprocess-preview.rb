cask "runprocess-preview" do
  version "3.6.0-RC.1"
  sha256 "d9e4f1224f80704502b10f90ac8025c83d1ba398f35cba6b27dc3e681b31f4b5"

  url "https://github.com/CaoHaoran-Dev/RunProcess/releases/download/v3.6.0-RC.1/RunProcess-Preview-3.6.0-RC.1.zip"
  name "RunProcess Preview"
  desc "Preview version of RunProcess"
  homepage "https://github.com/CaoHaoran-Dev/RunProcess"

  app "RunProcess Preview.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "/Applications/RunProcess Preview.app"]
  end
end
