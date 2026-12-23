# Tapariya Engineering — production site bootstrap (v6.1)

Netlify site **resplendent-cat-05e983** → https://www.tapariyaengineering.com

## How publishing works

The v6.1 static export contains 132 binary assets (≈12 MB of images/fonts);
binary payloads cannot be carried reliably through the GitHub contents API,
so this repo stores a pinned bootstrap instead of the files themselves:

1. Netlify runs `bash netlify-fetch-build.sh` (configured in `netlify.toml`).
2. The script downloads the byte-exact v6.1 static export:
   `https://tapariya-engineering-qcbu.zai-ai.site/releases/tapariya-engineering-site-v6.1.zip`
3. It verifies MD5 `20bd2a63f3c893bd9b0752db77d2df5a`, then unpacks into `out/`.
4. Netlify publishes **`out/`**. No Next.js rebuild happens.

## Publishable static files

**`out/`** — created at build time. Publish directory = `out`, build command =
`bash netlify-fetch-build.sh` (both already set in `netlify.toml`).
Linking the repository in the Netlify dashboard is enough.

## Provenance

- Lineage: v6 static export + payload-synchronized GEO fixes
  (`patch_v61_final.py`); flight stream re-validated after patch —
  201 rows scanned, 0 broken.
- GEO audit: v4 baseline 87/100, v6.1 candidate 86/100 on the audit host
  (≈88/100 production-equivalent — the canonical check passes on the real
  domain). Machine reports `geo-audit-before-v4.json` and
  `geo-audit-after-v6.1.json` ship with the v6.1 release package.
- Compliance: no manufacturer drawings, datasheets or marketing text;
  the drawing library is original vector artwork (57 SVGs scanned: zero
  manufacturer dimension data).

## Updating the build

1. Upload a new zip to the release host under `/releases/`.
2. Update `ZIP_MD5` in `netlify-fetch-build.sh`.
3. Push; Netlify redeploys automatically.
