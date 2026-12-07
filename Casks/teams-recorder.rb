cask "teams-recorder" do
  version "0.1.36"
  sha256 "9ec654191f8141da5e19ab7b2e0ec5a4556299c3a765c7896dbbf03b2c60b9e7"

  url "https://github.com/soudmaijer/teams-recorder/releases/download/v#{version}/TeamsRecorder-#{version}.dmg"
  name "Teams Recorder"
  desc "Records Microsoft Teams calls, transcribes and summarizes them on your Mac"
  homepage "https://github.com/soudmaijer/teams-recorder"

  # The app installs its own updates.
  auto_updates true
  depends_on macos: :sequoia

  app "Teams Recorder.app"

  # The app is not notarized: without the quarantine flag macOS opens it without the "not opened" dialog.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Teams Recorder.app"]
  end

  # Recordings and downloaded models in ~/Library/Application Support/TeamsRecorder are never removed.
  zap trash: "~/Library/Preferences/nl.sourcelabs.teamsrecorder.plist"
end
