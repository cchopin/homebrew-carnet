cask "carnet" do
  version "0.10.0"
  sha256 "2b0b194948825241364b7ab6f067baf94b4e662e8a217787edf0d4083515cc6c"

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
