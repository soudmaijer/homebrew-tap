cask "karaoke" do
  version "0.1.24"
  sha256 "b9e027b69d1c1984cca3505882bc570708869df17b29ab621ee6017aec6039dd"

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
