cask "carnet" do
  version "0.9.1"
  sha256 "ff1c3e3094ded97f5f7ec13037f2f14c6df7380af607d070087bcc3c89b7744a"

  url "https://github.com/cchopin/carnet/releases/download/v#{version}/Carnet-#{version}-macos-arm64.zip",
      verified: "github.com/cchopin/carnet/"
  name "Carnet"
  desc "Markdown notes kept as plain files and synced with your own Git repository"
  homepage "https://carnet.tely.info/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Carnet.app"

  uninstall quit: "app.carnet.bureau"

  # Notes are never touched: they live in ~/Carnet, or wherever the user put them.
  zap launchctl: "app.carnet.bureau",
      trash:     [
        "~/Library/Application Support/Carnet",
        "~/Library/Caches/app.carnet.bureau",
        "~/Library/LaunchAgents/app.carnet.bureau.plist",
        "~/Library/Preferences/app.carnet.bureau.plist",
        "~/Library/WebKit/app.carnet.bureau",
      ]
end
