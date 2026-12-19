# TabEvery for Homebrew

Install [TabEvery](https://tabevery.com) on your Mac with one line:

```sh
brew install --cask tabevery/tap/tabevery
```

TabEvery puts windows from any app into tabs, tiles them side by side, and shows every window with ⌥Tab. It needs macOS 14 or later and runs on Apple silicon and Intel. Homebrew downloads the same notarized DMG as [the download page](https://tabevery.com/download/) and checks its SHA-256.

TabEvery updates itself, so `brew upgrade` leaves it alone unless you add `--greedy`.

To remove it:

```sh
brew uninstall --cask tabevery          # keeps your settings and license key
brew uninstall --zap --cask tabevery    # also deletes settings, license key and logs
```

[Website](https://tabevery.com) · [Help](https://docs.tabevery.com) · [Changelog](https://tabevery.com/changelog/) · [support@tabevery.com](mailto:support@tabevery.com)
