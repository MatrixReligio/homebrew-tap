cask "wilco-host" do
  version "1.1.0"
  sha256 "ec60f072554f2d6e73ab0c9f46666e4efd1d9df8a4089f48675e9c6b48e84cd9"

  url "https://github.com/MatrixReligio/wilco-releases/releases/download/v#{version}/Wilco-Host-#{version}.dmg",
      verified: "github.com/MatrixReligio/wilco-releases/"
  name "Wilco Host"
  desc "Runs Pi coding agent sessions for the Wilco iPhone and iPad app"
  homepage "https://matrixreligio.com/en/products/wilco/"

  livecheck do
    url "https://raw.githubusercontent.com/MatrixReligio/wilco-releases/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Wilco Host.app"

  uninstall launchctl: "com.matrixreligio.wilco.host",
            quit:      "com.matrixreligio.wilco.hostapp"

  zap trash: [
    "~/Library/Application Support/Wilco",
    "~/Library/Caches/com.matrixreligio.wilco.hostapp",
    "~/Library/HTTPStorages/com.matrixreligio.wilco.hostapp",
    "~/Library/Preferences/com.matrixreligio.wilco.hostapp.plist",
  ]
end
