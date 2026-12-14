cask "lighter" do
  version "1.0.1"
  sha256 "c8201215531baf547b1d86ef36d964415aa622991e77d9424a2d278b4e55ca6d"

  url "https://github.com/416rehman/Lighter/releases/download/v#{version}/Lighter-#{version}-universal.dmg"
  name "Lighter"
  desc "Compress, convert, resize, trim, split, and combine 136 file types locally"
  homepage "https://github.com/416rehman/Lighter"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "Lighter.app"
  binary "#{appdir}/Lighter.app/Contents/MacOS/lighter"

  zap trash: [
    "~/Library/Application Support/Lighter",
    "~/Library/Caches/Lighter",
    "~/Library/Preferences/io.github.lighter-app.lighter.plist",
  ]
end
