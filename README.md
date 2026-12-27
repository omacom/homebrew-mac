# Homebrew tap for Omarchy on Mac

```
brew install omacom/mac/omarchy
brew install omacom/mac/reach
```

Or tap once, then use the short names:

```
brew tap omacom/mac
brew install omarchy
brew install reach
```

`omarchy` installs the Omarchy Installer app and opens it, the first step to running Omarchy on an Apple Silicon Mac (macOS 15 or later). Uninstalling the cask removes the app and its helper; it does not remove an Omarchy install. Use Remove Omarchy in the app for that.

`reach` installs `Reach.app` and the `reach` CLI to share one keyboard, mouse, and clipboard across macOS (Apple Silicon, macOS 13 or later) and Omarchy machines in your Circle. After installing, run `reach permissions`, `reach join <user@omarchy-host>`, `reach arrange <mac> <omarchy>`, and `reach service install`.

The `omarchy` cask is bumped automatically: every hour (or when the installer repo dispatches `installer-released`) a workflow reads the installer version the signed stable catalog of omacom/omarchy-mac-installer offers, verifies the catalog's signature, and opens a PR with that version and checksum. A newer installer release that stable hasn't promoted, such as an edge-only build, is not picked up, and the cask never moves back to an older version.

To try it on a Mac that has the older `scottjones/tap` tapped, run `brew untap scottjones/tap` first.
