# furoxr Homebrew Tap

Official Homebrew Tap for [Wink](https://runwink.link/) and macOS utilities by `furoxr`.

## Wink

Keyboard-driven window, tab, and workset switcher for macOS, with borderless Peek live previews.

- **System requirements**: macOS 13 Ventura or later on **Apple Silicon (M-series Macs only; Intel Macs are not supported)**
- **Trial & pricing**: 14-day full-featured free trial with no account or credit card required; one-time license available at [runwink.link](https://runwink.link/)
- **Updates**: Signed and notarized by Apple with built-in Sparkle 2 automatic updates

### Install

```sh
brew install --cask furoxr/tap/wink
```

### Upgrade

Wink updates itself via Sparkle 2, or you can upgrade via Homebrew:

```sh
brew upgrade --cask wink
```

### Uninstall

Remove the app while keeping local settings:

```sh
brew uninstall --cask wink
```

Remove the app and all local preferences, caches, and configuration files:

```sh
brew uninstall --cask --zap wink
```
