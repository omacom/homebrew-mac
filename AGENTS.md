# Omarchy Homebrew Tap (Mac)

Homebrew Cask tap (`brew install omacom/mac/omarchy`) publishing the notarized stable release of Omarchy Installer from [omacom/omarchy-mac-installer](https://github.com/omacom/omarchy-mac-installer). For the wider Apple Silicon Mac repository map and ownership boundaries, see [omacom/omarchy-mac-pkgs CONTRIBUTING.md](https://github.com/omacom/omarchy-mac-pkgs/blob/main/CONTRIBUTING.md).

## Contract & Invariants

- **Stable catalog is the sole version authority**: `.github/workflows/bump.yml` and `.github/stable-installer.sh` verify `catalog-stable.signed.json` against the pinned Ed25519 `TRUST_ROOT` (matching `Release/trust-root.ed25519.pub` in `omarchy-mac-installer`). Never manually bump `Casks/omarchy.rb` to an `edge` or `rc` release, and never downgrade `version` (Homebrew cannot downgrade a cask cleanly).
- **Key rotation coupling**: rotating `omarchy-mac-installer`'s catalog signing trust root requires updating `TRUST_ROOT` in `.github/workflows/bump.yml`.
- **Keep `postflight` launch semantics**: `Casks/omarchy.rb` intentionally uses `postflight` (not `postflight_steps`, which runs sandboxed and cannot launch `#{appdir}/Omarchy Installer.app` through LaunchServices). Revisit before Homebrew removes `postflight` support (currently noted in `Casks/omarchy.rb` comments).
- **Helper & uninstall parity**: keep `uninstall` (`org.omarchy.installer.helper` LaunchDaemon and privileged helper paths) and `zap` paths synchronized with `Packaging/identity.conf` in `omacom/omarchy-mac-installer`. Uninstalling the cask removes only the app and helper, never an installed Omarchy partition.

## Verification

Run before opening a PR:

```bash
ruby -c Casks/omarchy.rb
bash -n .github/stable-installer.sh
shellcheck .github/stable-installer.sh
```

## Style & Git

- For new and edited shell scripts, use two-space indentation, `[[ ]]` for string/file tests (quote string literals and right-hand variables in literal `==`/`!=` comparisons), and `(( ))` for numeric tests.
- Write Markdown in full unwrapped lines; break only at structural boundaries.
- Keep commits atomic and describe what changed. Include no AI attribution anywhere in commits, PRs, code, or docs.
