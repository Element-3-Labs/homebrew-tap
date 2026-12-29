cask "lithium" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.15"
  sha256 arm:   "e9a46eb75d3409486a46d86f807a3dc8da2c07049b2fc8a30e02976ce133e46f",
         intel: "0446dd6689f729d1e94020ef522104405e64e4ec7931c3babd26b974b823224d"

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
