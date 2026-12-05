# web

Frontend React SPA built with Vite and deployed to Cloudflare Pages.

**Status:** planned. No code yet.

## Planned stack

- React + Vite + TypeScript
- Biome for lint and format (`biome.json`)
- Hosted on Cloudflare Pages (`monorepo-<env>-web`)

## Planned layout

```text
apps/web/
├── biome.json
├── package.json
├── .nvmrc
└── src/
```

The API URL (`VITE_API_URL`) is set at build time, per environment.

CI/CD: [`.github/workflows/web.yml`](../../.github/workflows/web.yml). See [ADR 0003](../../docs/adr/0003-web-spa-on-cloudflare-pages.md).
