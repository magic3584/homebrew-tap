cask "serverbar" do
    version "1.0.0"
    sha256 "cc95a4699f133ddc85537c69fe5c046913bdb8028f824e2c776462346fa14e65"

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