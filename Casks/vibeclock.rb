cask "vibeclock" do
  version "1.1.0"
  sha256 "a9745eb84e83606cb92d6b5fc62a8705f1a078e3588331f864ac55e3ed40a37f"

  url "https://github.com/jackyzhu-chiyu/VibeClock/releases/download/v#{version}/BJClockUsageBar-macOS-arm64.zip"
  name "VibeClock (BJClockUsageBar)"
  desc "Clean-environment dual-timezone clock & concentric AI agent quota monitor"
  homepage "https://github.com/jackyzhu-chiyu/VibeClock"

  depends_on macos: ">= :sonoma"

  app "BJClockUsageBar.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/BJClockUsageBar.app"]
  end

  zap trash: [
    "~/Library/Application Support/BJClockUsageBar",
  ]
end
