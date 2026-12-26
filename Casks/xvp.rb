cask "xvp" do
  version "0.1.0"
  sha256 "718c8ea23c2fb13b7bb68af6c90566b4830bbe38f73a05385ccbe683e5338ae1"

  url "https://github.com/xvpfoundation/xvp/releases/download/v#{version}/XVP-macOS.dmg",
      verified: "github.com/xvpfoundation/xvp/"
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
