# AGENTS.md

Guidelines for AI coding agents working in this repository.
Humans: see [README.md](README.md).

## Project context

Product monorepo with independent apps:

| Path          | What                         | Stack                                                      |
| ------------- | ---------------------------- | ---------------------------------------------------------- |
| `apps/api`    | Backend API                  | .NET, deployed to Azure Container Apps                     |
| `apps/web`    | Frontend                     | React SPA (Vite), deployed to Cloudflare Workers           |
| `apps/mobile` | Mobile app                   | Flutter (Android + iOS), published to the stores           |
| `infra`       | Infrastructure               | Terraform (Azure + Cloudflare), one folder per environment |
| `docs`        | Architecture, ADRs, runbooks | Markdown + Mermaid                                         |

Shared platform resources (Container Apps Environment, Log Analytics) live in a separate repository and are only **read** here via `data` sources.

**Current status:** scaffolding. Most folders contain only a README describing what will live there.

## Before you start

1. Read the README of the app you are changing (`apps/<app>/README.md`).
2. If the app has its own `AGENTS.md`, follow it. It takes precedence over this file for that folder.
3. Check `docs/adr` for decisions related to your change.

## Ground rules

- **Language:** all code, comments, docs, commit messages and PR descriptions in English.
- **Scope:** keep changes inside a single app folder whenever possible. Cross-app changes must be called out in the PR description.
- **No language tooling at the root.** .NET files (`global.json`, `*.sln`, `Directory.*.props`) belong in `apps/api`. Node files (`package.json`, lockfiles) belong in `apps/web`. Flutter files (`pubspec.yaml`, `.fvmrc`) belong in `apps/mobile`.
- **Infra:** only create resources owned by this product. Never create or modify shared platform resources; reference them with `data` sources.
- **Secrets:** never commit secrets, connection strings, tokens or `.tfstate` files. Use environment variables or Key Vault.
- **Dependencies:** do not add new packages without a clear reason stated in the PR.
- **Decisions:** if a change introduces a new technology, pattern or service, add an ADR (`docs/adr/NNNN-title.md`, based on `0000-template.md`).

## Do not

- Run `terraform apply` or any deploy command. Terraform is applied locally by a human, never by an agent or CI.
- Push directly to `main`, force-push, or rewrite history.
- Edit workflows in `.github/workflows` unless the task is explicitly about CI/CD.
- Edit accepted ADRs. Supersede them with a new ADR instead.

## Verifying changes

Each app defines its own build, test and lint commands in its README / AGENTS.md.
Before finishing, run them for every app you touched and make sure they pass.

For infra changes, at minimum:

```bash
cd infra/envs/dev
terraform fmt -check
terraform init -backend=false
terraform validate
```

## Conventions

- Commits: [Conventional Commits](https://www.conventionalcommits.org) with the app as scope, e.g. `feat(api): add health endpoint`, `chore(infra): bump azurerm`.
- Branches: `feat/<short-description>`, `fix/<short-description>`.
- Docs: update the relevant README when behavior, commands or configuration change.
