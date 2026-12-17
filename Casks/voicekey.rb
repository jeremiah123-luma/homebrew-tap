cask "voicekey" do
  version "1.2.1"
  sha256 "c978f722a38a900c65349733946fd85ef6a739777a8ebb8855eec0adabd5bb44"

  url "https://github.com/jeremiah123-luma/voicekey/releases/download/v#{version}/VoiceKey-#{version}-macOS.zip"
  name "VoiceKey"
  desc "Speak to Claude Code from anywhere and read (or hear) the reply"
  homepage "https://github.com/jeremiah123-luma/voicekey"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "VoiceKey.app"

  uninstall quit: "com.jeremiahsleman.voicekey"

  zap trash: [
    "~/Library/Application Support/VoiceKey",
    "~/Library/Logs/VoiceKey.log",
    "~/Library/Preferences/com.jeremiahsleman.voicekey.plist",
  ]

  caveats <<~EOS
    VoiceKey is not notarized yet. If macOS refuses to open it the first time,
    go to System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
