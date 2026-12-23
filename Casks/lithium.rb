cask "lithium" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.9"
  sha256 arm:   "d1011bfb06e930a1e20211d448ded330faba90700e4c6c7f7c15e7dbce2f008e",
         intel: "3fff1686b869679eb875020a08b1ce956123dedb0de298922b6d3d2818433565"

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
