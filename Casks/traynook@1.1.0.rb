cask "traynook@1.1.0" do
  version "1.1.0"
  sha256 "325a308cf2bb6d2161cfd6b7f9b03ad28821975fbda3c393754d0e42cb672b6e"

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
