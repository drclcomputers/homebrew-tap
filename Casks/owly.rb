cask "owly" do
  version "2.0"
  sha256 "d3c693018fbb86252f1ea2a9d477a00cfe72a0d6de77c60e459d63ab8faec141"

  url "https://github.com/drclcomputers/Owly/releases/download/v#{version}/Owly.zip"
  name "Owly"
  desc "Pixel owl that lives on the desktop and doubles as an AI assistant"
  homepage "https://github.com/drclcomputers/Owly"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Owly.app"

  # Only needed while the app is unsigned/not notarized
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Owly.app"]
  end

  uninstall quit: "app.owly.desktop"

  zap trash: "~/Library/Preferences/app.owly.desktop.plist"
end
