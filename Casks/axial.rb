cask "axial" do
  version "0.1.0"
  sha256 "a4ae851d8a58d7d6d16e4ed6bb8dc54aeb6827014d402e09f44564bdb384d778"

  url "https://github.com/consi/axial/releases/download/v0.1.0/Axial-0.1.0-universal.pkg"
  name "Axial"
  desc "Native SpaceMouse and SpaceExplorer driver"
  homepage "https://github.com/consi/axial"

  depends_on macos: :ventura

  pkg "Axial-#{version}-universal.pkg"

  uninstall_preflight_steps do
    run "/bin/bash", args: ["-c", <<~SHELL]
      set -euo pipefail
      for name in Axial 3DconnexionClient 3DconnexionNavlib; do
        if [[ "$name" == Axial ]]; then
          bundle=/Applications/Axial.app
          plist="$bundle/Contents/Info.plist"
        else
          bundle="/Library/Frameworks/$name.framework"
          plist="$bundle/Resources/Info.plist"
        fi
        if [[ -e "$bundle" || -L "$bundle" ]]; then
          identity=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$plist")
          [[ "$identity" == "pro.jest.$name" ]] || {
            echo "Refusing to remove non-Axial bundle: $bundle" >&2
            exit 1
          }
        fi
      done
    SHELL
  end

  uninstall quit:    "pro.jest.Axial",
            pkgutil: "pro.jest.installer.Runtime"

  caveats <<~EOS
    Uninstall the 3Dconnexion driver and quit Axial and CAD apps before installing or upgrading.
    This installer requires administrator access. Binaries are ad-hoc signed; the package is not notarized.
    macOS may require approval in Privacy & Security before Axial can run.
    Open /Applications/Axial.app after installation and grant Accessibility access for shortcuts.
    Disable Start at login and quit Axial before uninstalling. Saved profiles are retained.
  EOS
end
