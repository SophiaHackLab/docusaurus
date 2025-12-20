#!/bin/bash

# Copy Test Reports to Static Directory
# This script copies test reports to the static directory for GitHub Pages deployment

set -e

REPORTS_HTML_SOURCE="test-results/html"
REPORTS_XML_SOURCE="test-results/junit.xml"
REPORTS_DEST="static/test-reports"

echo "Copying test reports to ${REPORTS_DEST}..."

# Create destination directory
mkdir -p "$REPORTS_DEST"

# Copy HTML reports
if [ -d "$REPORTS_HTML_SOURCE" ]; then
    cp -r "$REPORTS_HTML_SOURCE"/* "$REPORTS_DEST"/
    echo "✓ HTML test reports copied successfully"
else
    echo "❌ ERROR: No HTML test reports found at ${REPORTS_HTML_SOURCE}"
    exit 1
fi

# Copy XML report
if [ -f "$REPORTS_XML_SOURCE" ]; then
    cp "$REPORTS_XML_SOURCE" "$REPORTS_DEST"/junit.xml
    echo "✓ XML test report copied successfully"
else
    echo "❌ ERROR: No XML test report found at ${REPORTS_XML_SOURCE}"
    exit 1
fi

echo "✓ Test reports copy completed"

exit 0
