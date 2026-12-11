cask "tarjuman" do
  version "1.3"
  sha256 "104e40775e525b48e9538923153a12dec713687afa968415c4185b299d5c8774"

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
