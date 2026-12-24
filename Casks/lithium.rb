cask "lithium" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.10"
  sha256 arm:   "74f27e788a91c016d83cfd024bfc488ad3e07026b00575dfc13942462b48564a",
         intel: "58ed9fab1f4d2c323256fe34ffeb6c9c8b7d7e88c6e0a3270de052efc6ec3790"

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
