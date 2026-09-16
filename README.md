# consi's Homebrew tap

Install Axial, a native macOS SpaceMouse and SpaceExplorer driver:

```sh
brew tap consi/homebrew https://github.com/consi/homebrew
brew install --cask consi/homebrew/axial
```

The cask is published automatically after a successful [Axial release](https://github.com/consi/axial/releases).
It installs a universal Apple Silicon/Intel package and requires administrator access.
Uninstall the 3Dconnexion driver first and quit Axial and CAD applications before upgrading.
The initial release is ad-hoc signed and is not notarized.

```sh
brew update
brew upgrade --cask consi/homebrew/axial
brew uninstall --cask consi/homebrew/axial
```

Disable Start at login and quit Axial before uninstalling. Saved profiles are retained.
