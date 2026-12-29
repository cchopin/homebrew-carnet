#!/bin/sh
# Passe le cask à la dernière version publiée de Carnet, ou à celle donnée : ./mettre-a-jour.sh [0.8.0]
set -eu
cd "$(dirname "$0")"
version=${1:-$(gh release view -R cchopin/carnet --json tagName --jq '.tagName | ltrimstr("v")')}
case $version in
  *[!0-9.]* | "")
    echo "version inattendue : $version" >&2
    exit 1
    ;;
esac
dossier=$(mktemp -d)
trap 'rm -rf "$dossier"' EXIT
archive="Carnet-$version-macos-arm64.zip"
gh release download "v$version" -R cchopin/carnet -p "$archive" -D "$dossier"
# L'application doit être signée par Carnet et notarisée avant que son empreinte soit publiée.
ditto -x -k "$dossier/$archive" "$dossier"
codesign --verify --deep --strict -R '=anchor apple generic and certificate leaf[subject.OU] = "B33LW5DXTG"' "$dossier/Carnet.app"
spctl --assess --type execute "$dossier/Carnet.app"
empreinte=$(shasum -a 256 "$dossier/$archive" | cut -d' ' -f1)
sed -i '' -e "s/^  version \".*\"/  version \"$version\"/" -e "s/^  sha256 \".*\"/  sha256 \"$empreinte\"/" Casks/carnet.rb
git --no-pager diff --stat
echo "Carnet $version : $empreinte"
