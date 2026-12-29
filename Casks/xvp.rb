cask "xvp" do
  version "0.3.1"
  sha256 "b3fae197910e00078726a3070a66d10e182edcfc870a831b305daa9322ca285e"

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
