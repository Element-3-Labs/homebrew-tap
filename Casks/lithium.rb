cask "lithium" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.7"
  sha256 arm:   "b7874e0f26a15ccbcacdee86259dea59972680531ec20ffc7076faf09e1cc011",
         intel: "a3415c674ef19a87b4d636f541f705629da8498d33dc2297bd11163e9b2dbafe"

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
