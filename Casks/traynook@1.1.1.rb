cask "traynook@1.1.1" do
  version "1.1.1"
  sha256 "f0b6f05874723a6e40b9c8e986fb8f7023d9e0d2e9df4c5e847774dd03e26762"

  url "https://github.com/TrayNook/traynook/releases/download/v#{version}/TrayNook-#{version}.zip"
  name "TrayNook"
  desc "Menu bar organizer"
  homepage "https://github.com/TrayNook/traynook"

  auto_updates true
  conflicts_with cask: "traynook"
  depends_on macos: :ventura

  app "TrayNook.app"

  uninstall quit: "io.github.mahenzon.TrayNook"

  zap trash: [
    "~/Library/Application Support/io.github.mahenzon.TrayNook",
    "~/Library/Preferences/io.github.mahenzon.TrayNook.plist",
  ]

  caveats <<~EOS
    macOS may require approval in Privacy & Security before the first launch.
    Turn off Launch at Login in TrayNook settings before uninstalling.
    To switch releases, uninstall the installed TrayNook cask first.
    To keep this release, turn off automatic installation and update checks in TrayNook settings.
  EOS
end
