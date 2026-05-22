# B & H Rural Contracting Website

Astro + Tailwind static website for B & H Rural Contracting.

GitHub repo: `BHRural-Website`

## Stack

- Astro
- Tailwind CSS v4
- Static output suitable for Cloudflare Pages or VPS/Caddy hosting
- Sitemap generation
- SEO/Open Graph defaults
- Pages CMS config for GitHub-backed content editing

## Requirements

Node 22.12+ recommended.

On this VPS, use the local Node path if needed:

```bash
PATH=/root/.local/node/bin:$PATH npm run dev
PATH=/root/.local/node/bin:$PATH npm run build
```

## Commands

```bash
npm install
npm run dev
npm run build
npm run preview
```

## Editable client content

Main content lives in:

- `src/data/site.json` — business name, phone, email, SEO description, service area, navigation
- `src/data/services.json` — service cards and trust points
- `src/pages/index.astro` — homepage section layout/copy
- `public/uploads/` — client photos/assets

## Cloudflare Pages

Build command:

```bash
npm run build
```

Output directory:

```text
dist
```

Environment variables:

```text
NODE_VERSION=22
SITE_URL=https://bhruralcontracting.com.au
```

## VPS/Caddy deployment shape

If hosting on Stephen's VPS workflow, the expected shape is:

- Source: `/opt/sites/bh-rural-contracting`
- Public output: `/var/www/sites/bhruralcontracting.com.au/public`
- Build: `npm ci && npm run build`
- Publish: sync `dist/` into the Caddy public directory

Use `deploy.sh` as the starting deployment script and adjust paths if the final VPS paths differ.

## Notes before go-live

- Replace the gradient/photo placeholder cards with real client job photos.
- Confirm final service area wording.
- Confirm phone/email are correct.
- Add an Open Graph image at `public/og-image.jpg` if supplied.
