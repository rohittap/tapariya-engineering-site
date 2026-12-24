#!/usr/bin/env bash
# Netlify CI build — materialize the Tapariya Engineering v6.2.2 static export.
# No Next.js rebuild: the exact audited build (v6.2.1 base + v6.2.2 GEO fixes:
# full entity-name titles on contact/drawings, zero-missing @font-face rules)
# is fetched from the release host, MD5-verified, and unpacked into the
# publish directory.
set -euo pipefail

ZIP_URL="https://tapariya-engineering-qcbu.zai-ai.site/releases/tapariya-engineering-site-v6.2.2.zip"
ZIP_MD5="be11ed8b6d4d007f95c1e8a79c610517"

echo "Fetching v6.2.2 static export..."
curl -fsSL "$ZIP_URL" -o /tmp/site-v622.zip

echo "$ZIP_MD5  /tmp/site-v622.zip" | md5sum -c -
echo "MD5 verified."

rm -rf out
mkdir -p out
if command -v unzip >/dev/null 2>&1; then
  unzip -q /tmp/site-v622.zip -d out
else
  python3 -m zipfile -e /tmp/site-v622.zip out/
fi
rm -f /tmp/site-v622.zip

echo "Publish directory ready: out/ ($(find out -type f | wc -l) files)"
