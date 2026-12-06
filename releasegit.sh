#!/bin/bash

if [ -z "$1" ]; then
    echo "❌ Fehler: Keine Versionsnummer angegeben!"
    echo "💡 Beispiel: $0 10.26       (Monat.Jahr)" 
    exit 1
fi

VERSION="$1"
gh release create ${VERSION} --title "Lazarus-GNOME-${VERSION}" --notes "Lazarus-GNOME-${VERSION}"

