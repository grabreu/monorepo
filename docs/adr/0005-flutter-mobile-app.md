# 0005. Flutter mobile app

- **Status:** proposed
- **Date:** 2026-12-05

## Context

The product needs a mobile app on Android and iOS that consumes the existing API.

## Decision

Build a single Flutter app in `apps/mobile`, distributed through Google Play and the App Store. Test builds go to the Play internal track and TestFlight; production is promoted in the stores.

## Consequences

- One codebase for both platforms.
- No Terraform: the stores are not managed as infrastructure.
- Android builds run on every push to `main`. iOS builds need macOS runners (more expensive), so they only run when triggered manually (`workflow_dispatch`) from `main`.
- Signing keys (Android keystore, Apple certificates) live as `prd` environment secrets.
