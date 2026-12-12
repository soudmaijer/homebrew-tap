cask "teams-recorder" do
  version "0.5.0"
  sha256 "c8b88b85345fa56d27a43ba8db9bd0100768f274129766d6aa80e3aeb797cb0c"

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
