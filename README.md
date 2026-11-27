# Papilot Homebrew Tap

Official Homebrew tap for [Papilot](https://papilot.ai) on macOS.

## Install

```sh
brew tap PapilotAI/tap
brew trust PapilotAI/tap   # required on Homebrew 7+
brew install --cask PapilotAI/tap/papilot
```

Or tap first:

```sh
brew tap PapilotAI/tap
brew install --cask papilot
```

## Upgrade

Papilot includes a built-in incremental updater for minor app updates. To upgrade the full desktop shell through Homebrew:

```sh
brew upgrade --cask papilot
```

## Gatekeeper note

Papilot's macOS builds currently use ad hoc signing rather than an Apple Developer ID certificate. If macOS Gatekeeper blocks the first launch, allow Papilot in **System Settings → Privacy & Security**, or remove the quarantine attribute:

```sh
xattr -dr com.apple.quarantine "/Applications/Papilot.app"
```
