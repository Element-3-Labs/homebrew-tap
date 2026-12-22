cask "lithium" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.8"
  sha256 arm:   "7c4591182522585d030e5c0a925c4f465944d260fab3fc8facb0fa14aaaaba37",
         intel: "73181e11457753038ad07591225ac6fe99e1604ce96eaeec2646a6fdc65788c0"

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
