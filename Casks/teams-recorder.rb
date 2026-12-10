cask "teams-recorder" do
  version "0.4.3"
  sha256 "eea3feb0a78df623d62dbbd990945776bdd097ba75003673d61f65b5d6e6a7c9"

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
