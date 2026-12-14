cask "lighter" do
  version "1.0.0"
  sha256 "a39565b7e81d955a2081585850ae5ea96532a60019af09244bed206742da09a4"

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
