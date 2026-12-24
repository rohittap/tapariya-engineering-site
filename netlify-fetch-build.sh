#!/usr/bin/env bash
# Netlify CI build — materialize the Tapariya Engineering v6.2.3 static export.
# No Next.js rebuild: the exact audited build (v6.2.2 base + v6.2.3 fixes:
# /solutions/ RSC flight repair, unoptimized image config so the header logo
# and product/modal images never route through /_next/image, gauges
# category image restored) is fetched from the release host, MD5-verified,
# and unpacked into the publish directory.
set -euo pipefail

ZIP_URL="https://tapariya-engineering-qcbu.zai-ai.site/releases/tapariya-engineering-site-v6.2.3.zip"
ZIP_MD5="e6cc6861b2e5634ab21111fc64b6a891"

echo "Fetching v6.2.3 static export..."
curl -fsSL "$ZIP_URL" -o /tmp/site-v623.zip

echo "$ZIP_MD5  /tmp/site-v623.zip" | md5sum -c -
echo "MD5 verified."

rm -rf out
mkdir -p out
if command -v unzip >/dev/null 2>&1; then
  unzip -q /tmp/site-v623.zip -d out
else
  python3 -m zipfile -e /tmp/site-v623.zip out/
fi
rm -f /tmp/site-v623.zip

echo "Publish directory ready: out/ ($(find out -type f | wc -l) files)"
