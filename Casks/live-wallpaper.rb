cask "live-wallpaper" do
  version "2.0.0"
  sha256 "ff602dbe6dcfa2ac18bb73b52cd175d735922fab580477c0774b28fe56864304"

  url "https://github.com/jeremiah123-luma/live-wallpaper/releases/download/v#{version}/LiveWallpaper.dmg"
  name "Live Wallpaper"
  desc "Animated pixel-art wallpapers by Lukyan Art"
  homepage "https://github.com/jeremiah123-luma/live-wallpaper"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Live Wallpaper.app"

  uninstall quit: "com.jeremiahsleman.livewallpaper"

  zap trash: [
    "~/Library/Application Support/Live Wallpaper",
    "~/Library/Preferences/com.jeremiahsleman.livewallpaper.plist",
  ]

  caveats <<~EOS
    Live Wallpaper is not notarized yet. If macOS refuses to open it the first time,
    go to System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
