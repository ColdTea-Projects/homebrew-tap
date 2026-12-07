cask "pheobe" do
  version "0.1.0"
  sha256 "7351ee4ccf7be2c579782dfbba8b65f6d11bed3e6fd28d56426c38c5aa78d7ab"

  url "https://github.com/ColdTea-Projects/pheobe/releases/download/v#{version}/Pheobe_#{version}_universal.dmg"
  name "Pheobe"
  desc "Pixel-art cat that lives at the bottom of your screen"
  homepage "https://github.com/ColdTea-Projects/pheobe"

  depends_on macos: ">= :catalina"

  app "Pheobe.app"

  # The app is open source but not notarized by Apple (that needs a paid account),
  # so remove the download flag that would make macOS block it on first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Pheobe.app"]
  end

  uninstall quit: "io.github.pheobe"

  zap trash: [
    "~/Library/Caches/io.github.pheobe",
    "~/Library/WebKit/io.github.pheobe",
  ]

  caveats <<~EOS
    Pheobe has no Dock icon. Look for the cat at the bottom of your screen
    and the cat icon in the menu bar (Quit / Choose cat).
  EOS
end
