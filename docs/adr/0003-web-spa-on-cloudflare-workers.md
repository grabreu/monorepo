# 0003. Web SPA on Cloudflare Workers static assets

- **Status:** proposed
- **Date:** 2026-12-05

## Context

The frontend is a client-side app with no server rendering needs. Cloudflare now recommends Workers with static assets over Pages for new projects.

## Decision

Build a React SPA with Vite and serve it from a Cloudflare Worker with static assets (`monorepo-web-<env>`), deployed with `wrangler deploy`. The Worker and its custom domain are declared in `apps/web/wrangler.jsonc`, not in Terraform.

## Consequences

- Global CDN; SPA routing via `not_found_handling = "single-page-application"`.
- Terraform does not manage the web: `wrangler` creates the Worker, its custom domain and the DNS record.
- The API URL is baked in at build time, so each environment gets its own build.
