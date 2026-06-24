#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

DEB_SOURCE="${1:-./debs}"

if [ ! -d "$DEB_SOURCE" ]; then
    echo "Usage: $0 <path-to-deb-files>"
    echo "Example: $0 ./debs"
    exit 1
fi

# 添加所有 .deb 文件
for deb in "$DEB_SOURCE"/*.deb; do
    [ -f "$deb" ] || continue
    echo "Adding: $(basename $deb)"
    reprepro includedeb stable "$deb"
done

echo ""
echo "Repository updated!"
reprepro list stable
