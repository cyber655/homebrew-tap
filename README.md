# Homebrew tap for RusticPDF

Installs [RusticPDF](https://github.com/cyber655/rusticpdf), a simple, lightweight PDF editor, on Macs with Apple Silicon:

```sh
brew install cyber655/tap/rusticpdf
```

`brew upgrade rusticpdf` updates it, `brew uninstall rusticpdf` removes it.

The app is not signed by Apple. The cask therefore removes the mark that macOS puts on downloads, so that the app opens
without a warning.

After every release of RusticPDF, its workflow [Homebrew](https://github.com/cyber655/rusticpdf/actions/workflows/homebrew.yml)
runs `./update.sh` here, which puts the new version and checksum into the cask.
