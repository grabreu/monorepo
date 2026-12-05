# web

Frontend React SPA built with Vite and served by a Cloudflare Worker with static assets.

**Status:** planned. No code yet.

## Planned stack

- React + Vite + TypeScript
- Biome for lint and format (`biome.json`)
- pnpm for packages
- Cloudflare Worker with static assets (`monorepo-web-<env>`), deployed with `wrangler deploy --env <env>`

## Planned layout

```text
apps/web/
├── biome.json
├── package.json
├── wrangler.jsonc   # assets dir, SPA fallback, custom domain per env
├── .nvmrc
└── src/
```

The API URL (`VITE_API_URL`) is set at build time, per environment.

Planned `wrangler.jsonc` (per env: `name`, and `routes` with `custom_domain: true` for `dev.monorepo.grabreu.com` / `monorepo.grabreu.com`):

```jsonc
{
  "name": "monorepo-web-dev",
  "compatibility_date": "<date>",
  "assets": { "directory": "./dist", "not_found_handling": "single-page-application" },
  "routes": [{ "pattern": "dev.monorepo.grabreu.com", "custom_domain": true }]
}
```

CI/CD: [`.github/workflows/web.yml`](../../.github/workflows/web.yml). See [ADR 0003](../../docs/adr/0003-web-spa-on-cloudflare-workers.md).
