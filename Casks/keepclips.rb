cask "keepclips" do
  version "3.0"
  sha256 "1167e9f16a7c177cdc1708d493e42b4650c77b1fd46681a84c104e5e24ffb3b9"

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
