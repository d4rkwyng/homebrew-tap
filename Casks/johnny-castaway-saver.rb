cask "johnny-castaway-saver" do
  version "0.3.0"
  sha256 "72d42e8cb3d4113db4a00ef60e2750994376f278ac9224ff20a9d6b885f6804b"

  url "https://github.com/d4rkwyng/johnny-castaway-mac/releases/download/v#{version}/JohnnyCastaway-saver-v#{version}.zip"
  name "Johnny Castaway Screensaver"
  desc "Native recreation of the classic 1992 Sierra/Dynamix screensaver"
  homepage "https://github.com/d4rkwyng/johnny-castaway-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "johnny-castaway"
  depends_on macos: :monterey

  screen_saver "JohnnyCastaway.saver"

  zap trash: [
    "~/Library/Containers/com.apple.ScreenSaver.Engine.legacyScreenSaver/Data/Library/Application Support/JohnnyCastaway",
    "~/Library/Containers/com.apple.ScreenSaver.Engine.legacyScreenSaver/Data/Library/Preferences/ByHost/net.cyduck.JohnnyCastaway.*.plist",
  ]

  caveats <<~EOS
    This cask installs only the screensaver. For the easiest setup,
    install the johnny-castaway cask instead — it bundles the app AND
    this screensaver, and the app's welcome screen imports the resource
    files for both with one drag & drop:
      brew install --cask d4rkwyng/tap/johnny-castaway

    Otherwise: select it in your Mac's Screen Saver settings (under
    "Other" on macOS 14 and 15), then use Options… to import the original game's
    RESOURCE.MAP / RESOURCE.001 — still copyrighted, not bundled. See:
      https://github.com/d4rkwyng/johnny-castaway-mac#you-must-supply-the-original-game-files
  EOS
end
