# 0003. Web SPA on Cloudflare Pages

- **Status:** accepted
- **Date:** 2026-12-05

## Context

The frontend is a client-side app with no server rendering needs.

## Decision

Build a React SPA with Vite and host it on Cloudflare Pages.

## Consequences

- Global CDN and free preview deployments.
- The API URL is baked in at build time, so each environment gets its own build.
