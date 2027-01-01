cask "johnny-castaway" do
  version "0.4.2"
  sha256 "94622e1fa9994b6fefac2013d247ffa58ff6da1826484b5fd9b75e1f41137b72"

  url "https://github.com/d4rkwyng/johnny-castaway-mac/releases/download/v#{version}/JohnnyCastaway-v#{version}.zip"
  name "Johnny Castaway"
  desc "Native recreation of the classic 1992 Sierra/Dynamix screensaver"
  homepage "https://github.com/d4rkwyng/johnny-castaway-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "johnny-castaway-saver"
  depends_on macos: :monterey

  app "Johnny Castaway.app"
  screen_saver "JohnnyCastaway.saver"

  zap trash: [
    "~/Library/Application Support/JohnnyCastaway",
    "~/Library/Containers/com.apple.ScreenSaver.Engine.legacyScreenSaver/Data/Library/Application Support/JohnnyCastaway",
    "~/Library/Containers/com.apple.ScreenSaver.Engine.legacyScreenSaver/Data/Library/Preferences/ByHost/net.cyduck.JohnnyCastaway.*.plist",
    "~/Library/Preferences/net.cyduck.JohnnyCastaway.app.plist",
    "~/Library/Preferences/net.cyduck.JohnnyCastaway.sample-island.plist",
    "~/Library/Saved Application State/net.cyduck.JohnnyCastaway.app.savedState",
  ]

  caveats <<~EOS
    An island with a crab plays in the app and the screensaver right away.
    Johnny needs your own copy of the original screensaver, which is still
    copyrighted and not bundled. Its installer, johnnycastaway.exe, will do.
    Add it in Johnny Castaway.app, which sets up the screensaver too. Which
    files work:
      https://github.com/d4rkwyng/johnny-castaway-mac#you-must-supply-the-original-game-files
  EOS
end
