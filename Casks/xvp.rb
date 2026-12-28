cask "xvp" do
  version "0.3.0"
  sha256 "f4e364b234581990b29ba2c289ecdba3a3398a0814fa5b66f8c4d1f96f43326d"

  url "https://github.com/xvpfoundation/xvp/releases/download/v#{version}/XVP-macOS.dmg"
  name "XVP"
  desc "Video player"
  homepage "https://xvpfoundation.com/platforms/macos/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "XVP.app"

  # The rest of Caches/XVP belongs to every app with the SDK.
  zap trash: [
    "~/Library/Application Support/com.xvpfoundation.xvp.macos",
    "~/Library/Application Support/XVP/History.json",
    "~/Library/Caches/XVP/Posters",
    "~/Library/Preferences/com.xvpfoundation.xvp.macos.plist",
    "~/Library/Saved Application State/com.xvpfoundation.xvp.macos.savedState",
  ]
end
