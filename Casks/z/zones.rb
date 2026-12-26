cask "zones" do
  version "0.4.0"
  sha256 "00fe758e18ffc6f7153027c31926d35ebfe0df12dcc3424aa66c5744ccb6197c"

  url "https://zones.pinyridgelabs.com/Zones-#{version}.dmg"
  name "Zones"
  desc "Snap windows into custom layouts"
  homepage "https://zones.pinyridgelabs.com/"

  livecheck do
    url "https://zones.pinyridgelabs.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Zones.app"
end
