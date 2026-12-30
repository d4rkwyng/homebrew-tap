cask "first-light" do
  version "1.0.3"
  sha256 "2398fa0fb0098de3da602889f797477ae05bf4e02339efafab0b87543c9ed53f"

  url "https://github.com/d4rkwyng/first-light/releases/download/v#{version}/First-Light-#{version}.zip"
  name "First Light"
  desc "Living Apple-1 — the 1976 machine chip-by-chip, with real emulation"
  homepage "https://github.com/d4rkwyng/first-light"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "First Light.app"

  zap trash: [
    "~/Library/Preferences/net.cyduck.FirstLight.plist",
    "~/Library/Saved Application State/net.cyduck.FirstLight.savedState",
  ]
end
