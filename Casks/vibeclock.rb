cask "vibeclock" do
  version "1.2.1"
  sha256 "d73a99cb3591712dd02156a457081dd08656607fcc0f2cc813b8ecfb533b476a"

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
