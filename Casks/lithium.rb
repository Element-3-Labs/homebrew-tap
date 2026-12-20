cask "lithium" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.6"
  sha256 arm:   "147cd909451e6eba75a0285442909f6c225058e3dfc4cf90d1e5b9c0b2c56364",
         intel: "f48e02fed800aa09c8679b3b262c00653c368efb5492b0782c3263adb9927a4f"

  url "https://github.com/Element-3-Labs/lithium/releases/download/v#{version}/Lithium_#{version}_#{arch}.dmg"
  name "Lithium"
  desc "Media server and player for movies, shows and music"
  homepage "https://lithium.stream/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Lithium.app"

  zap trash: [
    "~/Library/Application Support/computer.lithium.desktop",
    "~/Library/Caches/computer.lithium.desktop",
    "~/Library/Preferences/computer.lithium.desktop.plist",
    "~/Library/WebKit/computer.lithium.desktop",
  ]
end
