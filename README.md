# monorepo

> Test repository for a product monorepo layout: .NET API on Azure Container Apps + React SPA on Cloudflare Workers, infrastructure as code with Terraform.

**Status:** 🚧 scaffolding — apps and infra are placeholders.

## Overview

```mermaid
flowchart LR
  user((User)) --> web[web<br/>React SPA<br/>Cloudflare Workers]
  web --> api[api<br/>.NET<br/>Azure Container Apps]
  ci[GitHub Actions] -->|image| ghcr[(GHCR)]
  ghcr --> api
```

| Component | Stack        | Hosting                 | Path                         | Status  |
| --------- | ------------ | ----------------------- | ---------------------------- | ------- |
| API       | .NET         | Azure Container Apps    | [`apps/api`](apps/api)       | planned |
| Web       | React + Vite | Cloudflare Workers      | [`apps/web`](apps/web)       | planned |
| Mobile    | Flutter      | Google Play + App Store | [`apps/mobile`](apps/mobile) | planned |
| Infra     | Terraform    | Azure + Cloudflare      | [`infra`](infra)             | planned |

## Repository layout

```text
apps/        one folder per app, each with its own tooling (no language-specific files at the root)
infra/       product Terraform, one folder per environment (dev, prd)
docs/        architecture, ADRs and runbooks
.github/     CI/CD workflows, one per app
```

## Environments

| Environment | Web                        | API                            |
| ----------- | -------------------------- | ------------------------------ |
| dev         | `dev.monorepo.grabreu.com` | `api.dev.monorepo.grabreu.com` |
| prd         | `monorepo.grabreu.com`     | `api.monorepo.grabreu.com`     |

## CI/CD

- `api.yml`: build → test → push image to GHCR → deploy dev → deploy prd
- `web.yml`: build → test → deploy dev → deploy prd
- `mobile.yml`: analyze → test → Play internal track (main) + TestFlight (manual run only, macOS runners are expensive)
- `infra.yml`: fmt → validate → tflint (checks only; `terraform plan`/`apply` run locally, see [infra/README.md](infra/README.md))

Each workflow only runs when its app folder changes (Markdown-only changes are skipped).
Deploys only run from `main`. Approval for `prd` is optional, via required reviewers on the GitHub environment.

## Getting started

Each app has its own README with prerequisites and commands:

- [API](apps/api/README.md)
- [Web](apps/web/README.md)
- [Mobile](apps/mobile/README.md)
- [Infra](infra/README.md)

## Documentation

- [Architecture](docs/architecture/overview.md)
- [Architecture Decision Records](docs/adr)
- [Runbooks](docs/runbooks)
- [AGENTS.md](AGENTS.md): guidelines for AI coding agents

## Conventions

- Commits follow [Conventional Commits](https://www.conventionalcommits.org) (`feat(api): ...`)
- `main` is protected; all changes go through pull requests
- Significant decisions get a new ADR in `docs/adr`
- All code and documentation are written in English

## License

[MIT](LICENSE)
