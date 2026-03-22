cask "keepclips" do
  version "2.1"
  sha256 "5120d134e618ab2d82ac0388ae3fe5015fce77bea19de33e1f1e9f0e3d88b470"

  url "https://keepclips.app/downloads/KeepClips-#{version}.dmg"
  name "KeepClips"
  desc "Clipboard manager with smart categories, OCR, and sensitive content blocking"
  homepage "https://keepclips.app"

  depends_on macos: ">= :sonoma"

  app "KeepClips.app"

  zap trash: [
    "~/Library/Application Support/KeepClips",
    "~/Library/Application Support/KeepClipsMedia",
    "~/Library/Containers/com.buffer.clipboard",
    "~/Library/Logs/KeepClips",
    "~/Library/Preferences/com.buffer.clipboard.plist",
  ]
end
