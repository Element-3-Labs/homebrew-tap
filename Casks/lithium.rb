cask "lithium" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.14"
  sha256 arm:   "c75a95778e4e814a278c390dee6e69cdaff47814e6f324ad9374811ae35b6964",
         intel: "4fb00cb43e47f2db2e984fd393a907439d1d4a0948b8dec2e70ccc62af83b1ce"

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
