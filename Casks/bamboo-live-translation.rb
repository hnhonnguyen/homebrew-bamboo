cask "bamboo-live-translation" do
  version "0.6.30"
  sha256 "85e1d993abc469c35e49cd244af35c40d7a9244ea9e05a553a6d9987d1d070e3"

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
  binary "#{appdir}/Bamboo Live Translation.app/Contents/MacOS/bamboo-mcp"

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
