# Cynaptic's Homebrew tap

[Homebrew](https://brew.sh) casks for Cynaptic's Mac apps.

| Cask | App |
|---|---|
| `brink` | [Brink](https://www.brinkbar.com/): notes and task lists in a panel at the edge of the screen |
| `brink-terminal-helper` | [Brink Terminal Helper](https://www.brinkbar.com/terminal-helper/): runs the shells for Brink's terminal tabs (Brink Pro) |

Both need macOS 26 (Tahoe) or later.

## Install

```sh
brew install --cask cynaptic-tech/tap/brink
```

For terminal tabs, also:

```sh
brew install --cask cynaptic-tech/tap/brink-terminal-helper
```

**Have Brink from the App Store?** Quit it and drag it from Applications to the Trash first: to macOS
the two are the same app. Your notes and settings stay. Brink Pro bought in the App Store doesn't
unlock this copy; see [the download page](https://www.brinkbar.com/download/).

**On an Intel Mac**, Homebrew itself is no longer supported. The apps still run on Intel: download
them from [brinkbar.com](https://www.brinkbar.com/download/) instead.

## Update and remove

Both apps update themselves.

```sh
brew uninstall --cask brink
```

Your notes stay on your Mac, even with `--zap`.

## For maintainers

After publishing a new version on brinkbar.com, change the cask's `version` (`<version>,<build>`) and
`sha256` (`shasum -a 256 <file>`), then commit and push. Publish the download first: a cask that
names a file that isn't there can't be installed.
