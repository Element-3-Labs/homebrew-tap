cask "lithium" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.4"
  sha256 arm:   "1ab39591c317f79ad1dce30c6dbf552b0d7ac7235810a942f66cbfb86fa3b8c8",
         intel: "06ac80c591c9da923add59adff085859cf43b514673e826acac2125b55fe4593"

  url "https://github.com/Element-3-Labs/lithium/releases/download/v#{version}/Lithium_#{version}_#{arch}.dmg",
      verified: "github.com/Element-3-Labs/lithium/"
  name "Lithium"
  desc "Media server and player for movies, shows and music"
  homepage "https://lithium.stream/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "Lithium.app"

  zap trash: [
    "~/Library/Application Support/computer.lithium.desktop",
    "~/Library/Caches/computer.lithium.desktop",
    "~/Library/Preferences/computer.lithium.desktop.plist",
    "~/Library/WebKit/computer.lithium.desktop",
  ]
end
