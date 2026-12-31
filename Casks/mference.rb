cask "mference" do
  version "0.6.0"
  sha256 "b222fc6bc5ff42fcefdc630081e69273acfa2157329698c03cb9fac4b4f91dd6"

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
