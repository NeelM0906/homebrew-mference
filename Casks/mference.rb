cask "mference" do
  version "0.4.0"
  sha256 "d4d30f3c1fd76482627635e2c9324a3ab7e57e6cdd01d405e6e99e2970c17db0"

  url "https://github.com/NeelM0906/Mference/releases/download/v#{version}/Mference.dmg"
  name "Mference"
  desc "Private on-device AI assistant with its own inference engine"
  homepage "https://neelm0906.github.io/Mference/"

  livecheck do
    url "https://neelm0906.github.io/Mference/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Mference.app"

  zap trash: [
    "~/Library/Application Support/ai.mference.app",
    "~/Library/Application Support/Mference",
    "~/Library/Application Support/MferenceMac",
    "~/Library/Caches/ai.mference.app",
    "~/Library/HTTPStorages/ai.mference.app",
    "~/Library/Logs/Mference",
    "~/Library/Preferences/ai.mference.app.plist",
    "~/Library/Saved Application State/ai.mference.app.savedState",
  ]
end
