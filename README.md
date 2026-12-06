# TursiThePanda's Homebrew tap

```sh
brew tap tursithepanda/tap
brew trust --cask tursithepanda/tap/bamboo-files   # Homebrew asks you to trust third-party casks once
brew install --cask tursithepanda/tap/bamboo-files
```

| Cask | What it is |
|---|---|
| [bamboo-files](Casks/bamboo-files.rb) | [Bamboo Files](https://github.com/TursiThePanda/bamboo-files): file manager with SFTP, FTP, S3, network shares that stay connected, archives and Android phones (no macFUSE needed) |
| [droidmount](Casks/droidmount.rb) | [Droidmount](https://github.com/TursiThePanda/droidmount): Android phones as Finder disks (installs macFUSE too) |

Replace `bamboo-files` with `droidmount` for the other cask.

These apps are not in Homebrew's main cask repository because that only accepts apps
signed and notarized with a paid Apple developer account. Both update themselves after
the first install.
