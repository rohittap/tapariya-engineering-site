#!/usr/bin/env bash
# Netlify CI build — materialize the Tapariya Engineering v6.2.5 static export.
# No Next.js rebuild: the exact audited build (v6.2.4 base + v6.2.5 speed
# optimizations: Forminit SDK loads lazily on first RFQ/Quote Basket
# interaction — zero third-party network cost on initial page load,
# navbar /logo.png resized to a crisp 480x148 (~92% smaller), brand logos
# capped at 320px width, studio/category/industry art re-compressed at
# quality 82 (in-scope image weight cut ~51%), loading="eager" +
# fetchpriority="high" only on the navbar logo and hero pump,
# loading="lazy" + decoding="async" on everything below the fold) is
# fetched from the release host, MD5-verified, and unpacked into the
# publish directory.
set -euo pipefail

ZIP_URL="https://tapariya-engineering-qcbu.zai-ai.site/releases/tapariya-engineering-site-v6.2.5.zip"
ZIP_MD5="44141ea0e30a8502f2afef82caedbe9d"

echo "Fetching v6.2.5 static export..."
curl -fsSL "$ZIP_URL" -o /tmp/site-v625.zip

echo "$ZIP_MD5  /tmp/site-v625.zip" | md5sum -c -
echo "MD5 verified."

rm -rf out
mkdir -p out
if command -v unzip >/dev/null 2>&1; then
  unzip -q /tmp/site-v625.zip -d out
else
  python3 -m zipfile -e /tmp/site-v625.zip out/
fi
rm -f /tmp/site-v625.zip

echo "Publish directory ready: out/ ($(find out -type f | wc -l) files)"
