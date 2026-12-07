# J20 Labs Homebrew Tap

Homebrew casks for apps by [J20 Labs](https://j20.dev).

## NuboNotch

The notch hub for your Mac: clipboard history, file shelf, media controls and more.
Apple Silicon, macOS 14 or later. [nubonotch.j20.dev](https://nubonotch.j20.dev)

```sh
brew tap j20labs/tap
brew trust j20labs/tap
brew install --cask nubonotch
```

`brew trust` is how Homebrew 7 and later lets you install from taps outside Homebrew's own.

NuboNotch updates itself, so `brew upgrade` leaves it alone. To remove the app and its data:

```sh
brew uninstall --zap --cask nubonotch
```
