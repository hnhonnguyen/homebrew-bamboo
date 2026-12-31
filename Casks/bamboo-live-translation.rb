cask "bamboo-live-translation" do
  version "0.6.12"
  sha256 "dd9257a45f97df6dc2fe06204435ec2dc15b0d17091fe5a9888f8cd1964d1e57"

  url "https://github.com/hnhonnguyen/homebrew-bamboo/releases/download/v#{version}/Bamboo-Live-Translation-#{version}.dmg"
  name "Bamboo Live Translation"
  desc "On-device live speech translation (TinyASR + Hy-MT2 + TTS)"
  homepage "https://github.com/hnhonnguyen/bamboo-live-translation"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Bamboo Live Translation.app"

  zap trash: [
    "~/Library/Application Support/com.bamboo.livetranslation",
    "~/Library/Caches/com.bamboo.livetranslation",
    "~/Library/Preferences/com.bamboo.livetranslation.plist",
  ]
end
