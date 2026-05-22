# Pages CMS client editing

This starter is ready for Pages CMS. Pages CMS edits files in GitHub and commits changes back to the repo. GitHub Actions can then build the Astro site and deploy `dist/` to the VPS.

## Editable files

Pages CMS is configured by `.pages.yml` at the repo root.

Client-editable content currently lives in:

- `src/data/site.json` — business details, phone, email, service area, nav links.
- `src/data/services.json` — service cards and trust points.
- `public/uploads/` — client-uploaded images/files.

The Astro app still imports through:

- `src/data/site.ts`
- `src/data/services.ts`

Those TypeScript files are thin wrappers around the JSON files so the site remains easy to use from Astro components.

## Client access flow

1. Push this repo to GitHub.
2. Keep the repo private unless the client is comfortable with it being public.
3. Give the client access through Pages CMS/GitHub, not through SSH or SFTP.
4. Client edits content in Pages CMS.
5. Pages CMS commits the content change to GitHub.
6. GitHub Actions builds the Astro site.
7. GitHub Actions deploys `dist/` to the VPS public folder.

## VPS deployment target

For Stephen's VPS/Caddy layout, deploy to:

```text
/var/www/sites/<domain>/public
```

The source checkout can stay under:

```text
/opt/sites/<site>
```

Do not give clients shell access to either path.

## Recommended GitHub secrets for VPS deploy

Add these secrets in the GitHub repo:

```text
VPS_HOST=76.13.23.208
VPS_USER=<deploy user>
VPS_SSH_KEY=<private key for deploy user>
VPS_PUBLIC_PATH=/var/www/sites/<domain>/public
SITE_URL=https://<domain>
```

Use a restricted deploy user/key where practical. Avoid using the root SSH key for client sites.

## Pages CMS URL

Once the repo has been pushed, open Pages CMS and connect the GitHub repository:

```text
https://app.pagescms.org/
```

Pages CMS will read `.pages.yml` from the selected branch and show the editable sections.
