cask "bamboo-live-translation" do
  version "0.6.12"
  sha256 "f940fc1072488400883b9987ac7eeb2827ee2672fe938859e72b157a98d18ace"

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

  zap trash: [
    "~/Library/Application Support/com.bamboo.livetranslation",
    "~/Library/Caches/com.bamboo.livetranslation",
    "~/Library/Preferences/com.bamboo.livetranslation.plist",
  ]
end
