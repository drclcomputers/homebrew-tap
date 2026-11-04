cask "launchpad" do
  version "2.7.3"
  sha256 "cc6030cb5513c480cf2f9d70408491786e1c44b19b4171c9e9bb093f6bb31f4d"

  url "https://github.com/drclcomputers/homebrew-tap/releases/download/v#{version}/Launchpad.zip"
  name "Launchpad"
  desc "Reimplementation of the classic Launchpad app grid for macOS"
  homepage "https://github.com/drclcomputers/Launchpad"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"

  app "Launchpad.app"

  # Only needed while the app is unsigned/not notarized
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Launchpad.app"]
  end

  zap trash: "~/Library/Preferences/com.drclcomputers.Launchpad.plist"
end
