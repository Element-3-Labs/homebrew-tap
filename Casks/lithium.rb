cask "lithium" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.16"
  sha256 arm:   "91a154d8e54ac717d4c26307f8dbc6be3dd777070f06023f18109c3512e77179",
         intel: "a1de28cf34aac33f42c9e620f9e8b0f3a9fd9b57d390cd1d535b88f064a02f99"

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
