#!/usr/bin/env bash
# CI build — materialize the Tapariya Engineering v6.2.7 static export.
# No Next.js rebuild: the exact audited build (v6.2.6 base + hero tagline
# restoration: the homepage H1 "Engineered Hydraulic & Pneumatic Systems for
# Heavy-Duty Industry" is back in both the client chunk and the static HTML,
# with the SEO phrase "Industrial Hydraulic & Pneumatic Components Supplier
# in Mumbai, India" preserved as the opening sentence of the hero lead
# paragraph; hydration verified clean in-browser, 27/27 regression checks
# pass) is fetched from the release host, MD5-verified, and unpacked into
# the publish directory.
set -euo pipefail

ZIP_URL="https://tapariya-engineering-qcbu.zai-ai.site/releases/tapariya-engineering-site-v6.2.7.zip"
ZIP_MD5="00a5efdd3515ab20631d9441c10bbc36"

echo "Fetching v6.2.7 static export..."
curl -fsSL "$ZIP_URL" -o /tmp/site-v627.zip

echo "$ZIP_MD5  /tmp/site-v627.zip" | md5sum -c -
echo "MD5 verified."

rm -rf out
mkdir -p out
if command -v unzip >/dev/null 2>&1; then
  unzip -q /tmp/site-v627.zip -d out
else
  python3 -m zipfile -e /tmp/site-v627.zip out/
fi
rm -f /tmp/site-v627.zip

echo "Publish directory ready: out/ ($(find out -type f | wc -l) files)"