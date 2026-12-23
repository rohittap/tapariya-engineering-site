#!/usr/bin/env bash
# Netlify CI build — materialize the Tapariya Engineering v6.2.1 static export.
# No Next.js rebuild: the exact audited build (flight stream re-validated 201/0
# broken, hydration-consistent payload patches) is fetched from the release
# host, MD5-verified, and unpacked into the publish directory.
set -euo pipefail

ZIP_URL="https://tapariya-engineering-qcbu.zai-ai.site/releases/tapariya-engineering-site-v6.2.1.zip"
ZIP_MD5="21c88de1e8691dbb3fcb3765fce34639"

echo "Fetching v6.2.1 static export..."
curl -fsSL "$ZIP_URL" -o /tmp/site-v621.zip

echo "$ZIP_MD5  /tmp/site-v621.zip" | md5sum -c -
echo "MD5 verified."

rm -rf out
mkdir -p out
if command -v unzip >/dev/null 2>&1; then
  unzip -q /tmp/site-v621.zip -d out
else
  python3 -m zipfile -e /tmp/site-v621.zip out/
fi
rm -f /tmp/site-v621.zip

echo "Publish directory ready: out/ ($(find out -type f | wc -l) files)"
