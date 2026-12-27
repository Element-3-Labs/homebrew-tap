cask "lithium" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.11"
  sha256 arm:   "b0eb9e47381daae387d78849c48b60a739c5a143f32462bbd91350e751a37f4f",
         intel: "9bd361b3449c3adf497742c93156bd3bae935251a976e3fb01f2075c919edbd7"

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
