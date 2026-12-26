# Rendered from the release's SHA256SUMS.
cask "adbramble" do
  version "0.1.34"
  sha256 "283a27b8c75e400f6a771f8205d2d1f84ebb68531eff5a341cf93fff72729c3f"

  url "https://api.spider.cloud/data/download/shield/macos?version=#{version}&utm_source=homebrew"
  name "Adbramble"
  desc "Blocks ads and trackers. Adbramble is free because it shares your connection"
  homepage "https://adbramble.com/"

  livecheck do
    url "https://api.spider.cloud/data/shield/releases"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "Adbramble.app"

  # The app installs a root LaunchDaemon that repoints the system resolver at
  # itself. `--uninstall-service` restores the saved DNS servers before it
  # removes the daemon, so it has to run first. The daemon keeps that state
  # under root's data dir, hence HOME=/var/root.
  uninstall early_script: {
              executable:   "/usr/bin/env",
              args:         ["HOME=/var/root", "/usr/local/bin/shield_daemon", "--uninstall-service"],
              sudo:         true,
              must_succeed: false,
            },
            launchctl:    [
              "com.spidercloud.shield",
              "Spider Shield",
            ],
            quit:         "com.spidercloud.shield",
            delete:       [
              "/Library/LaunchDaemons/com.spidercloud.shield.plist",
              "/usr/local/bin/shield_daemon",
              "/var/run/spider-shield.sock",
            ]

  zap delete: [
        "/Library/Logs/SpiderShield",
        "/var/root/Library/Application Support/SpiderShield",
      ],
      trash:  [
        "~/.spider-shield",
        "~/Library/Application Support/com.spidercloud.shield",
        "~/Library/Application Support/SpiderShield",
        "~/Library/Caches/com.spidercloud.shield",
        "~/Library/LaunchAgents/Spider Shield.plist",
        "~/Library/Preferences/com.spidercloud.shield.plist",
        "~/Library/Saved Application State/com.spidercloud.shield.savedState",
        "~/Library/WebKit/com.spidercloud.shield",
      ]

  caveats "Adbramble is free because it shares your connection. Open Adbramble to finish setup. Terms: https://spider.cloud/shield/terms/"
end
