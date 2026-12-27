cask "lithium" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.12"
  sha256 arm:   "c74c319beac13e68b1c909142ac3d3d268de6598e6deef6cea29fd1653049c45",
         intel: "757ef21226bcc3fa646b57797c49a858548723734dfe519b06cab5df754f5b24"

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
