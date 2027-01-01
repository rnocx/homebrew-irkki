# Irkki for Homebrew

Install [Irkki](https://github.com/rnocx/irkki) with one command. Homebrew adds this tap automatically.

## Terminal on macOS and Linux

```sh
brew install rnocx/irkki/irkki
irkki
```

Homebrew builds the terminal client from a tagged source archive and handles the Go build dependency. The [web client](https://rnocx.github.io/irkki/web/) stays off until you run `/web password` and `/web start` in Irkki.

For a smaller executable without the web client, choose this variant instead.

```sh
brew install rnocx/irkki/irkki-noweb
```

Both formulae install the `irkki` command. Uninstall the current variant before switching. If you also installed Irkki with Go, use `type -a irkki` to see which copy your shell runs.

## Desktop on macOS 26 Tahoe or later

The app is universal, for Intel and Apple silicon.

```sh
brew install --cask rnocx/irkki/irkki-desktop
```

Releases after 0.5.0 include OTR in this one app. For OTR with 0.5.0, install `irkki-desktop-otr` instead. From the next release that cask installs the same app and is marked deprecated, so you can switch whenever you like:

```sh
brew uninstall --cask irkki-desktop-otr
brew install --cask rnocx/irkki/irkki-desktop
```

The app can be installed next to a terminal formula. It is ad hoc signed, so macOS may ask you to approve the first launch.

## Updates

```sh
brew update
brew upgrade rnocx/irkki/irkki
```

Substitute the installed formula name or use `brew upgrade --cask rnocx/irkki/irkki-desktop` for the desktop app.

The [update workflow](https://github.com/rnocx/homebrew-irkki/actions/workflows/update.yml) checks the latest stable [GitHub release](https://github.com/rnocx/irkki/releases). It is scheduled twice an hour, though GitHub often delays scheduled runs by hours. It also supports manual runs from the Actions tab. It uses GitHub's SHA-256 digests for the disk images and calculates the checksum of the tagged source archive. It never downgrades a package or replaces a checksum for the same version.
