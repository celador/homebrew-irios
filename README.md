# Homebrew tap for Irios

```sh
brew install --cask celador/irios/irios
```

Installs Irios Desktop for Mac, the direct-download build from https://irios.cloud (notarized, Universal:
Apple Silicon and Intel, macOS 26 or later). The app updates itself (Sparkle), so the cask has
`auto_updates true` and `brew upgrade` leaves it alone unless you pass `--greedy`.

The Mac App Store version is the same app; install one or the other, since both are `/Applications/Irios.app`.

## Maintenance

`Casks/irios.rb` is bumped by the Irios release script (`scripts/release_mac_direct.sh --publish` in the app
repo), which uploads the DMG, updates `https://irios.cloud/mac/appcast.xml`, rewrites `version` and `sha256`
here, commits and pushes. Check a bump with:

```sh
brew audit --cask --online --strict celador/irios/irios
brew livecheck --cask celador/irios/irios
```
