# api

Backend API in .NET, packaged as a container image and deployed to Azure Container Apps.

**Status:** planned. No code yet.

## Planned stack

- .NET (version pinned in `global.json`)
- Container image published to GHCR (`ghcr.io/grabreu/monorepo-api`)
- Hosted on Azure Container Apps (`ca-monorepo-api-<env>-brs` in `rg-monorepo-<env>-brs`)

## Planned layout

```text
apps/api/
├── .editorconfig    # C# rules
├── global.json
├── *.sln
├── src/
├── tests/
└── Dockerfile
```

CI/CD: [`.github/workflows/api.yml`](../../.github/workflows/api.yml). See [ADR 0002](../../docs/adr/0002-dotnet-api-on-aca.md).
