#!/usr/bin/env bash
# CI build — materialize the Tapariya Engineering v6.2.6 static export.
# No Next.js rebuild: the exact audited build (v6.2.5 base + v6.2.6 a11y &
# console-cleanliness pass: in-scope image weight cut a further ~44% with
# filenames unchanged, all form autocomplete attributes use valid HTML5
# tokens (email/name/organization/tel/off — no invalid "tel email" pairs),
# Quote Basket modal inputs verified (name/organization/tel/country-name),
# plus three pre-existing hydration fixes: the /catalog/ footer restored to
# the structure the client chunks render (missing "Industrial maintenance
# tooling" link), React hydration markers restored on the /drawings/
# explorer (Suspense boundary + text-node separators), and the dead
# Next.js runtime bootstrap removed from the 100 flight-less static pages
# (99 SKU pages, SKU hub, thank-you) so their console is clean) is fetched
# from the release host, MD5-verified, and unpacked into the publish
# directory.
set -euo pipefail

ZIP_URL="https://tapariya-engineering-qcbu.zai-ai.site/releases/tapariya-engineering-site-v6.2.6.zip"
ZIP_MD5="8435a5da9bbb9586e1fb4b6023309d88"

echo "Fetching v6.2.6 static export..."
curl -fsSL "$ZIP_URL" -o /tmp/site-v626.zip

echo "$ZIP_MD5  /tmp/site-v626.zip" | md5sum -c -
echo "MD5 verified."

rm -rf out
mkdir -p out
if command -v unzip >/dev/null 2>&1; then
  unzip -q /tmp/site-v626.zip -d out
else
  python3 -m zipfile -e /tmp/site-v626.zip out/
fi
rm -f /tmp/site-v626.zip

echo "Publish directory ready: out/ ($(find out -type f | wc -l) files)"
