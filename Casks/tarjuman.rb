cask "tarjuman" do
  version "1.3.1"
  sha256 "d40604a6b753e721acc22130f1199d4a722e6b2731dd3556c495bf8fe7679d18"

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
