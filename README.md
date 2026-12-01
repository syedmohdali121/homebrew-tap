# syedmohdali121/tap

Homebrew tap for [SimpleMuteMac](https://github.com/syedmohdali121/SimpleMuteMac), one
shortcut to mute your microphone from anywhere on macOS.

```bash
brew install --cask syedmohdali121/tap/simplemutemac
```

Needs macOS 13 or later on Apple silicon.

- **Updates:** SimpleMuteMac updates itself (Settings › About), so `brew upgrade` leaves it
  alone. `brew upgrade --cask --greedy simplemutemac` updates it through Homebrew instead.
- **Uninstall:** `brew uninstall --cask simplemutemac`, or with `--zap` to also remove its
  settings, logs and browser registration files.

SimpleMuteMac is signed with its own certificate rather than notarized by Apple, so this
cask isn't in Homebrew's official repository. The cask checks the download's SHA-256 and
clears macOS's quarantine flag after installing, so it opens without the "damaged" prompt.

The cask is updated by SimpleMuteMac's release script; please report problems in the
[main repository](https://github.com/syedmohdali121/SimpleMuteMac/issues).
