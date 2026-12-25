#!/bin/bash
# Builds the search test data download for the Search quality docs page.
#
#   scripts/make_searchtests_zip.sh
#
# Run it when the test data in s2oserver changes; the zip is then deployed like any other file in html/.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SOURCE_PARENT="$ROOT/../s2oserver/maintenance"
SOURCE_FOLDER="searchtests"
TARGET="$ROOT/html/docs/search/searchtests.zip"

[ -d "$SOURCE_PARENT/$SOURCE_FOLDER" ] || { echo "missing $SOURCE_PARENT/$SOURCE_FOLDER" >&2; exit 1; }

BUILD_DIR="$(mktemp -d)"
(cd "$SOURCE_PARENT" && zip -r -X -q "$BUILD_DIR/searchtests.zip" "$SOURCE_FOLDER" \
    -x "*/__pycache__/*" -x "*.pyc" -x "*.DS_Store")
mv "$BUILD_DIR/searchtests.zip" "$TARGET"
rmdir "$BUILD_DIR"

unzip -l "$TARGET"
