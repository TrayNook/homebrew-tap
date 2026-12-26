# TrayNook Homebrew tap

Install [TrayNook](https://github.com/TrayNook/traynook) from its
maintainer-run Homebrew tap. The universal app runs on Apple silicon and Intel Macs.

## Install

```sh
brew install --cask traynook/tap/traynook
```

If macOS blocks opening an ad-hoc build, use **System Settings → Privacy &
Security → Open Anyway** after trying to open it. See
[Apple's instructions](https://support.apple.com/en-us/102445). Updates may require
Accessibility approval again.

TrayNook targets stable macOS majors receiving current Apple security updates.
The minimum is macOS 13.0. See the [release notes](https://github.com/TrayNook/traynook/releases/latest) for tested environments.

## Update

```sh
brew update
brew upgrade --cask --greedy traynook
```

TrayNook can also download signed updates and install them when you quit.
Manage automatic updates in **Settings → General → Updates**.

## Uninstall

Turn off **Launch at Login** in TrayNook Settings and quit TrayNook before running

```sh
brew uninstall --cask traynook
```

To also erase saved layout and preferences, use

```sh
brew uninstall --cask --zap traynook
```

The optional cleanup removes the saved layout and preferences belonging to
`io.github.mahenzon.TrayNook`. It currently leaves downloaded update caches in
`~/Library/Caches/io.github.mahenzon.TrayNook/Updates`.

## Install a specific version

The [release workflow](https://github.com/TrayNook/traynook/actions/workflows/homebrew-tap.yaml)
keeps the default cask on the newest stable release and adds a
[versioned cask](Casks/) for each published version. Older casks use their
original GitHub release ZIPs and checksums.

All versions install `TrayNook.app`. To switch from the default cask to 1.1.0,
quit TrayNook and run the following commands. Uninstalling without `--zap`
preserves your layout and preferences.

```sh
brew uninstall --cask traynook
brew install --cask traynook/tap/traynook@1.1.0
```

To stay on that version, turn off **Check for updates automatically** and
**Automatically download and install updates** in **Settings → General → Updates**.
