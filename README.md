# monorepo

> Product monorepo template: .NET API on Azure Container Apps + React SPA on Cloudflare Pages, infrastructure as code with Terraform.

**Status:** 🚧 scaffolding — apps and infra are placeholders.

## Using this template

After creating a repository from this template:

- [ ] Find every value to replace: `grep -rn "TODO(template)" .`
- [ ] Rename the product (`monorepo`): `app_name` in `infra/envs/*/*.tfvars`, README titles, workflow names
- [ ] HCP Terraform: organization and workspaces (`<app>-dev`, `<app>-prd`) in `infra/envs/*/backend.tf`, Execution Mode **Local**
- [ ] Shared platform names (RG and Container Apps Environment) in `infra/envs/*/data.tf`
- [ ] Cloudflare account, zone and domains in `infra/envs/*/*.tfvars`, `web.yml` and the Environments table below
- [ ] GHCR image name in `api.yml`
- [ ] GitHub: create `dev` and `prd` environments (required reviewer on `prd`) and add their secrets
- [ ] Regenerate `infra/envs/*/.terraform.lock.hcl` with `terraform providers lock` (see [infra/README.md](infra/README.md))
- [ ] GitHub: add a ruleset for `main` (require pull request and passing checks); rulesets are not copied with the template

## Overview

```mermaid
flowchart LR
  user((User)) --> web[web<br/>React SPA<br/>Cloudflare Pages]
  web --> api[api<br/>.NET<br/>Azure Container Apps]
  ci[GitHub Actions] -->|image| ghcr[(GHCR)]
  ghcr --> api
```

| Component | Stack        | Hosting                 | Path                         | Status  |
| --------- | ------------ | ----------------------- | ---------------------------- | ------- |
| API       | .NET         | Azure Container Apps    | [`apps/api`](apps/api)       | planned |
| Web       | React + Vite | Cloudflare Pages        | [`apps/web`](apps/web)       | planned |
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

- `api.yml`: build → test → push image to GHCR → deploy dev → deploy prd (manual approval)
- `web.yml`: build → test → deploy dev → deploy prd (manual approval)
- `mobile.yml`: analyze → test → Play internal track (main) + TestFlight (manual run only, macOS runners are expensive)
- `infra.yml`: fmt → validate → plan (dev, prd) → apply dev → apply prd (manual approval)

Each workflow only runs when its app folder changes (Markdown-only changes are skipped).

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
