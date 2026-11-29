cask "vibeclock" do
  version "1.2.0"
  sha256 "0e0243e8c65d91cc0f7a2438819cd40a0565cc607fb26e1755b127826806bdb7"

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
