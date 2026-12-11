cask "tarjuman" do
  version "1.4"
  sha256 "bbf7fa71af947e95b763542ac16eea2895258931cbd8368e9c27273614e5d6df"

  url "https://github.com/mohmedmedht2015-crypto/Tarjuman/releases/download/v#{version}/Tarjuman.zip"
  name "Tarjuman"
  desc "Live subtitles and translation for any meeting, on-device"
  homepage "https://github.com/mohmedmedht2015-crypto/Tarjuman"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Tarjuman.app"

  zap trash: [
    "~/Library/Preferences/com.momedhat.tarjuman.plist",
    "~/Library/Saved Application State/com.momedhat.tarjuman.savedState",
  ]
end
