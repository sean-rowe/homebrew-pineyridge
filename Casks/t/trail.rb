cask "trail" do
  version "0.8.0"
  sha256 "fa6d8dcf3a462dfc1c589580ce99c5e0d2fa7bab59e93d5ce95b844161825bc4"

  url "https://trail.pinyridgelabs.com/Trail-#{version}.dmg"
  name "Trail"
  desc "Navigate back and forward through window history"
  homepage "https://trail.pinyridgelabs.com/"

  livecheck do
    url "https://trail-pinyridgelabs.web.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Trail.app"
end
