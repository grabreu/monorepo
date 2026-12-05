# 0004. GHCR for images, HCP Terraform for state

- **Status:** accepted
- **Date:** 2026-12-05

## Context

We need a container registry and a remote Terraform backend with locking.

## Decision

- Publish container images to GitHub Container Registry (GHCR).
- Store Terraform state in HCP Terraform (organization `grabreu`), one workspace per environment (`monorepo-dev`, `monorepo-prd`), with execution mode **Local**.

## Consequences

- No Azure Container Registry or state storage account to pay for or manage.
- Plans and applies run where Terraform is invoked (laptop or CI), using that environment's Azure credentials; HCP Terraform only stores state and locks.
- CI needs a `TF_TOKEN_app_terraform_io` secret.
