cask "pheobe" do
  version "1.2.0"
  sha256 "444951f56e736a888f1287d32941c8f06beb14959cc849ed5056f8ecba2dbb34"

  url "https://github.com/ColdTea-Projects/pheobe/releases/download/v#{version}/Pheobe_#{version}_universal.dmg"
  name "Pheobe"
  desc "Pixel-art cat that lives at the bottom of your screen"
  homepage "https://github.com/ColdTea-Projects/pheobe"

  app "Pheobe.app"

  # The app is open source but not notarized by Apple (that needs a paid account),
  # so remove the download flag that would make macOS block it on first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Pheobe.app"]
  end

  uninstall quit: "io.github.pheobe"

  zap trash: [
    "~/Library/Application Support/io.github.pheobe",
    "~/Library/Caches/io.github.pheobe",
    "~/Library/WebKit/io.github.pheobe",
  ]

  caveats <<~EOS
    Pheobe has no Dock icon. Look for the cat at the bottom of your screen
    and the cat icon in the menu bar (reminders, sleep, choose cat, quit).
  EOS
end
