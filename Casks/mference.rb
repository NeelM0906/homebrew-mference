cask "mference" do
  version "0.3.0"
  sha256 "e6734675e48c5c0e7409d410c73f41f14a856cd98c739580e1e7700c929c3307"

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
