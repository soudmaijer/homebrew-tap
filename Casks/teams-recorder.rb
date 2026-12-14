cask "teams-recorder" do
  version "0.7.0"
  sha256 "cd2034b551a70619c06e814518cf91f96f32a43c28f791c3e852552f0f1d3b60"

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
