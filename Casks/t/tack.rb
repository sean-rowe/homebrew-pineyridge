cask "tack" do
  version "1.3.0"
  sha256 "3289ff4dd2519aab9cfd07bff9130d7d7ebfbce386949c9d50ba1532687e854a"

  url "https://tack.website/Tack-#{version}.dmg"
  name "Tack"
  desc "Group windows into tabs and switch between them"
  homepage "https://tack.website/"

  livecheck do
    url "https://tack.pinyridgelabs.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Tack.app"
end
