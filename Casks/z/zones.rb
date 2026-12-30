cask "zones" do
  version "0.5.0"
  sha256 "36b3fef550bba04ed0378d4a8c082123b985b50620002454e5b0225b2505163b"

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
