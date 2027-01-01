cask "lithium" do
  arch arm: "aarch64", intel: "x64"

  version "0.10.0"
  sha256 arm:   "72ecc1fda9940e26efc0cf3786348ea0baeb497dac2cf73667969e7d93090906",
         intel: "b3382cbe24afa9e9266260259ce2811d6844a54b54ac49359fa7adc6ba223859"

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
