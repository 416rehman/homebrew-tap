cask "lighter" do
  version "1.0.2"
  sha256 "9e719a52dcc7bac284c1bfbcbacd732bcedb5e0fa6fbd747007495f0f5b68267"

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
