# Tapariya Engineering — production site bootstrap (v6.2)

Netlify site **resplendent-cat-05e983** → https://www.tapariyaengineering.com

## How publishing works

The v6.2 static export contains 132 binary assets (≈12 MB of images/fonts);
binary payloads cannot be carried reliably through the GitHub contents API,
so this repo stores a pinned bootstrap instead of the files themselves:

1. Netlify runs `bash netlify-fetch-build.sh` (configured in `netlify.toml`).
2. The script downloads the byte-exact v6.2 static export:
   `https://tapariya-engineering-qcbu.zai-ai.site/releases/tapariya-engineering-site-v6.2.zip`
3. It verifies MD5 `68afb84156f33347a75a1a19022e1940`, then unpacks into `out/`.
4. Netlify publishes **`out/`**. No Next.js rebuild happens.

## Publishable static files

**`out/`** — created at build time. Publish directory = `out`, build command =
`bash netlify-fetch-build.sh` (both already set in `netlify.toml`).
Linking the repository in the Netlify dashboard is enough.

## Provenance

- Lineage: v6.1 static export + payload-synchronized SEO/AEO/GEO fixes
  (v6.2 patch set: crawlability, marquee alt dedup, H1 + Organization
  alternateName, footer consolidation, 7 FAQ answers in initial HTML via
  Radix forceMount, SKU anchor links, ISO 1219 citation, visible freshness
  timestamp, catalog methodology note). Flight stream re-validated after
  patching — 201 pages scanned, 0 broken rows. Headless check: 0 React
  hydration errors, 0 console errors (390x844 + 1440x900).
- GEO audit (same engine, same audit host): v4 baseline 87/100 → v6.1 86/100
  → **v6.2 88/100** (≈90/100 production-equivalent — G-CANONICAL passes on the
  real domain). Machine reports: `geo-audit-before-v4.json`,
  `geo-audit-after-v6.1.json`, `geo-audit-after-v6.2.json`.
- Compliance: no manufacturer drawings, datasheets or marketing text;
  the drawing library is original vector artwork (57 SVGs scanned: zero
  manufacturer dimension data). Unknown specs continue to show
  "Specification on request".

## Updating the build

1. Upload a new zip to the release host under `/releases/`.
2. Update `ZIP_MD5` in `netlify-fetch-build.sh`.
3. Push; Netlify redeploys automatically.
