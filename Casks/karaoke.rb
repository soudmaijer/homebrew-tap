cask "karaoke" do
  version "0.1.26"
  sha256 "fdb1a8157027d8f29b1afb502779ce6fcfe5439f1d062f2aad6d42de559484c5"

  url "https://github.com/soudmaijer/karaoke/releases/download/v#{version}/Karaoke-#{version}.dmg"
  name "Karaoke"
  desc "Sing along with any song in Spotify"
  homepage "https://github.com/soudmaijer/karaoke"

  # The app installs its own updates.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Karaoke.app"

  # The app is not notarized: without the quarantine flag macOS opens it without the "not opened" dialog.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Karaoke.app"]
  end

  # The songs it learned, in ~/Library/Application Support/Karaoke/songs, are never removed.
  zap trash: [
    "~/Library/Application Support/Karaoke/packages",
    "~/Library/Application Support/Karaoke/python",
    "~/Library/Application Support/Karaoke/refiner-packages",
    "~/Library/Caches/Karaoke",
    "~/Library/Logs/Karaoke.log",
  ]
end
