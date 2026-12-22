#!/bin/bash
# Puts a published release of RusticPDF into the cask: the newest one, or the
# one given as an argument, such as ./update.sh 0.2.0. The workflow "Homebrew" in
# the repository of RusticPDF calls this after every release.
set -euo pipefail
cd "$(dirname "$0")"
repository=https://github.com/cyber655/rusticpdf
cask=Casks/rusticpdf.rb

version=${1:-}
if [ -z "$version" ]; then
  # GitHub forwards this address to the newest release, which is named after its version.
  page=$(curl -fsSL --retry 3 -o /dev/null -w '%{url_effective}' "$repository/releases/latest")
  version=${page##*/v}
fi
if [[ ! $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Not a version: $version" >&2
  exit 1
fi
folder=$(mktemp -d)
trap 'rm -rf "$folder"' EXIT
curl -fsSL --retry 3 -o "$folder/dmg" "$repository/releases/download/v$version/RusticPDF-$version-macos-arm64.dmg"
sum=$(shasum -a 256 "$folder/dmg" | cut -d' ' -f1)
sed -e "s/^  version \".*\"$/  version \"$version\"/" -e "s/^  sha256 \".*\"$/  sha256 \"$sum\"/" "$cask" > "$folder/cask"
cat "$folder/cask" > "$cask"
echo "$cask now has version $version"
