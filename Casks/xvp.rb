cask "xvp" do
  version "0.4.0"
  sha256 "5aa416f6ad885aba50baab10fc78b500ec371e0096f68afb5255c539c1a0276d"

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
