#!/usr/bin/env bash
# Netlify CI build — materialize the Tapariya Engineering v6.2.4 static export.
# No Next.js rebuild: the exact audited build (v6.2.3 base + v6.2.4 fixes:
# all quote-request forms wired to Forminit endpoint /f/4n84x5s4gol with fi-*
# field naming (inline Technical RFQ on / and /contact/, Quote Basket drawer,
# static RFQ form on the tooling solutions page), legacy Netlify Forms
# (__forms.html) removed, FAQ #02 manufacturer list deduplicated to 35,
# catalog verification date moved to December 24, 2026) is fetched from the
# release host, MD5-verified, and unpacked into the publish directory.
set -euo pipefail

ZIP_URL="https://tapariya-engineering-qcbu.zai-ai.site/releases/tapariya-engineering-site-v6.2.4.zip"
ZIP_MD5="d6a3dc69ba5991994d9aa129fa1dff47"

echo "Fetching v6.2.4 static export..."
curl -fsSL "$ZIP_URL" -o /tmp/site-v624.zip

echo "$ZIP_MD5  /tmp/site-v624.zip" | md5sum -c -
echo "MD5 verified."

rm -rf out
mkdir -p out
if command -v unzip >/dev/null 2>&1; then
  unzip -q /tmp/site-v624.zip -d out
else
  python3 -m zipfile -e /tmp/site-v624.zip out/
fi
rm -f /tmp/site-v624.zip

echo "Publish directory ready: out/ ($(find out -type f | wc -l) files)"
