cask "bamboo-live-translation" do
  version "0.6.17"
  sha256 "72027dd365f3b81f7e446420df7c41705d82a0ceb02bd1bf341870b3b16a333e"

  url "https://github.com/hnhonnguyen/homebrew-bamboo/releases/download/v#{version}/Bamboo-Live-Translation-#{version}-arm64.dmg"
  name "Bamboo Live Translation"
  desc "On-device live speech translation (TinyASR + Hy-MT2 + TTS)"
  homepage "https://github.com/hnhonnguyen/bamboo-live-translation"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Bamboo Live Translation.app"

  caveats <<~EOS
    Bamboo Live Translation is ad-hoc signed (not notarized by Apple).
    If macOS blocks the first launch:
      1. Try opening the app once.
      2. Open System Settings -> Privacy & Security and click "Open Anyway".
    Or clear the quarantine flag from Terminal:
      xattr -dr com.apple.quarantine "/Applications/Bamboo Live Translation.app"
  EOS

  zap trash: [
    "~/Library/Application Support/com.bamboo.livetranslation",
    "~/Library/Caches/com.bamboo.livetranslation",
    "~/Library/Preferences/com.bamboo.livetranslation.plist",
  ]
end
