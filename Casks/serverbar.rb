cask "serverbar" do
    version "1.0.1"
    sha256 "21dd2aa1292fef92cb5ea9f72f186ae0f7d1ee9ad7744b979663b8bbc24f382f"

    url "https://github.com/magic3584/ServerBar/releases/download/v#{version}/ServerBar.zip"
    name "ServerBar"
    desc "macOS menu bar app for monitoring server usage"
    homepage "https://github.com/magic3584/ServerBar"

    depends_on macos: ">= :sonoma"

    app "ServerBar.app"

    zap trash: [
      "~/Library/Preferences/com.serverbar.app.plist",
      "~/Library/Caches/com.serverbar.app",
    ]
  end