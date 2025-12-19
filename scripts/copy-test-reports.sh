#!/bin/bash

# Copy Test Reports to Static Directory
# This script copies test reports to the static directory for GitHub Pages deployment

set -e

REPORTS_SOURCE="test-results/html"
REPORTS_DEST="static/test-reports"

echo "Copying test reports from ${REPORTS_SOURCE} to ${REPORTS_DEST}..."

if [ -d "$REPORTS_SOURCE" ]; then
    mkdir -p "$REPORTS_DEST"
    cp -r "$REPORTS_SOURCE"/* "$REPORTS_DEST"/ 2>/dev/null || true
    echo "✓ Test reports copied successfully"
else
    echo "⚠ No test reports found at ${REPORTS_SOURCE}"
    echo "  Skipping report copy..."
fi

exit 0
