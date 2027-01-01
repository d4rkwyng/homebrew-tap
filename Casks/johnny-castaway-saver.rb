cask "johnny-castaway-saver" do
  version "0.4.2"
  sha256 "7c8e692a4c54514c34e8d953906722ceccfdd986094d6d0f13815d2ee1ce4732"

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
    this screensaver, and the app imports the game files for both with
    one drag & drop:
      brew install --cask d4rkwyng/tap/johnny-castaway

    Otherwise: select it in your Mac's Screen Saver settings (under
    "Other" on macOS 14 and later). An island with a crab plays right away.
    For Johnny, use Options… to import your own copy of the original
    screensaver, such as johnnycastaway.exe — still copyrighted, not
    bundled. See:
      https://github.com/d4rkwyng/johnny-castaway-mac#you-must-supply-the-original-game-files
  EOS
end
