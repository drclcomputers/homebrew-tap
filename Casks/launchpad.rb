cask launchpad do
  version 2.7.3
  sha256 PASTE_SHA256_HERE

  url https://github.com/drclcomputers/Launchpad/releases/download/v#{version}/Launchpad.zip
  name Launchpad
  desc Reimplementation of the classic Launchpad app grid for macOS
  homepage https://github.com/drclcomputers/Launchpad

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos:  :tahoe

  app Launchpad.app

  postflight do
    system_command /usr/bin/xattr,
                   args: [-dr, com.apple.quarantine, #{appdir}/Launchpad.app]
  end

  zap trash: ~/Library/Preferences/com.drclcomputers.Launchpad.plist
end
