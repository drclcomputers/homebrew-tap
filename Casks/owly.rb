cask "owly" do
  version "2.0"
  sha256 "ac5cd824e9265d7e5d021902b3ec311401f9f7e3950a6404a95fd024cc3ad50e"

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
