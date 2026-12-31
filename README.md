[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/mdws-org/homebrew-tap/badge)](https://scorecard.dev/viewer/?uri=github.com/mdws-org/homebrew-tap)

# mdws-org Homebrew tap

Casks and formulae for software published by mdws-org.

```
brew install mdws-org/tap/squint
```

Squint is a macOS image optimizer that compresses to a perceptual target and keeps the colour profile. Source, releases and README: https://github.com/mdws-org/squint. The cask installs the same signed and notarized dmg the release page offers, and the application updates itself with Sparkle afterwards, so the cask is only the first install.

On Linux, the command-line tool alone:

```
brew install mdws-org/tap/squint-cli
```

It installs the prebuilt `squint` binary from the same release, for x86-64 and arm64, and needs glibc 2.35 or later. It is not signed, and it is not offered on a Mac, where the cask installs the application.
