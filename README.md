# Tapariya Engineering — production site bootstrap (v6.2.1)

Netlify site **resplendent-cat-05e983** → https://www.tapariyaengineering.com

## How publishing works

The v6.2.1 static export contains ~200 binary assets (≈15 MB of images/fonts);
binary payloads cannot be carried reliably through the GitHub contents API,
so this repo stores a pinned bootstrap instead of the files themselves:

1. GitHub Actions (`.github/workflows/deploy.yml`) or Netlify's repo-linked
   build runs `bash netlify-fetch-build.sh`.
2. The script downloads the byte-exact v6.2.1 static export:
   `https://tapariya-engineering-qcbu.zai-ai.site/releases/tapariya-engineering-site-v6.2.1.zip`
3. It verifies MD5 `21c88de1e8691dbb3fcb3765fce34639`, then unpacks into `out/`.
4. Netlify publishes **`out/`**. No Next.js rebuild happens.

## Automated GitHub → Netlify CI

`.github/workflows/deploy.yml` runs on every push to `main` (and manually via
workflow_dispatch):

1. assembles `out/` from the MD5-pinned export (fetch + `md5sum -c`),
2. runs a **lychee** link check over all 200 pages — `--root-dir` resolves the
   site-absolute links (`/images/...`, `/sku/...`) inside the assembled export;
   external links are reported in the job summary but never block the deploy
   (`fail: false`),
3. deploys `out/` straight to Netlify production with
   `nwtgck/actions-netlify@v3.0`.

Required repository secrets (Settings → Secrets and variables → Actions):
- `NETLIFY_AUTH_TOKEN` — Netlify personal access token (User settings →
  Applications → New access token)
- `NETLIFY_SITE_ID` — site API id shown under Site configuration → Site
  information (`resplendent-cat-05e983` dashboard name; the id itself is the
  long hex value on the same page)

Until both secrets are set, Netlify's repo-linked build (the same
`netlify-fetch-build.sh`) still publishes on every push — both pipelines
produce byte-identical output from the same pinned zip.

## Provenance (v6.2.1 — rebuild of the lost v6.2 release)

The v6.2 zip was lost from the release host before Netlify could rebuild
(fetch returned 404, production stayed on v6.1). v6.2.1 re-derives the full
v6.2 patch set from the v6.0 export (payload-synchronized: static HTML +
RSC flight rows + client chunks, flight T-row lengths repaired — 201 files
scanned, 0 broken rows) and adds:

- **Missing images fixed**: `images/families/counter-balance-valve.webp` and
  `images/families/gear-pump.webp` (referenced by `data/catalog.json`) were
  absent from the export; every referenced asset is now verified present —
  0 missing across 200 pages, CSS and client JSON.
- **FAQ #02 dedup**: every FAQ item — including #02 — renders exactly once;
  answers ship in the initial HTML via Radix forceMount with the closed-state
  CSS rule, no duplicated injection.
- **Marquee second loop**: the 18 duplicated logo images carry `alt=""` +
  `aria-hidden="true"`; the first loop keeps its meaningful alt text.
- H1 keyword alignment ("Industrial Hydraulic & Pneumatic Components Supplier
  in Mumbai, India"), SKU anchor links in the try-line, ISO 1219 citation,
  metrics methodology note, footer consolidation + visible freshness timestamp
  (`December 23, 2026`), Organization `alternateName`, crawlability schemas.

## Publishable static files

**`out/`** — created at build time. Publish directory = `out`, build command =
`bash netlify-fetch-build.sh` (both already set in `netlify.toml`).
Linking the repository in the Netlify dashboard is enough.

## Compliance

- no manufacturer drawings, datasheets or marketing text; the drawing library
  is original vector artwork (zero manufacturer dimension data). Unknown specs
  continue to show "Specification on request".

## Updating the build

1. Upload a new zip to the release host under `/releases/`.
2. Update `ZIP_MD5` (and the URL if the filename changes) in
   `netlify-fetch-build.sh`.
3. Push; GitHub Actions and/or Netlify redeploys automatically.
