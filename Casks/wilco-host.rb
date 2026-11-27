cask "wilco-host" do
  version "1.0.3"
  sha256 "354dcb97d1dac77216f27fedb08585118080eed082a268785a87fde9bba12aed"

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
