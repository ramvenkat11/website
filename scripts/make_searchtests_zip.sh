#!/bin/bash
# Builds the search test data download for the Search tests docs page.
#
#   scripts/make_searchtests_zip.sh
#
# scripts/deploy.sh runs it on every deploy. The zip in html/ is replaced only when its contents
# change, so an unchanged zip is not uploaded again.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SOURCE_PARENT="$ROOT/../s2oserver/maintenance"
SOURCE_FOLDER="searchtests"
TARGET="$ROOT/html/docs/search/searchtests.zip"

[ -d "$SOURCE_PARENT/$SOURCE_FOLDER" ] || { echo "missing $SOURCE_PARENT/$SOURCE_FOLDER" >&2; exit 1; }

BUILD_DIR="$(mktemp -d)"
(cd "$SOURCE_PARENT" && zip -r -X -q "$BUILD_DIR/searchtests.zip" "$SOURCE_FOLDER" \
    -x "*/__pycache__/*" -x "*.pyc" -x "*.DS_Store")
if [ -f "$TARGET" ] && cmp -s "$BUILD_DIR/searchtests.zip" "$TARGET"; then
    rm "$BUILD_DIR/searchtests.zip"
    echo "searchtests.zip is unchanged"
else
    mv "$BUILD_DIR/searchtests.zip" "$TARGET"
    echo "searchtests.zip rebuilt"
    unzip -l "$TARGET"
fi
rmdir "$BUILD_DIR"
