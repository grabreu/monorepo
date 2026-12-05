# 0004. GHCR for images, Azure Storage for Terraform state

- **Status:** accepted
- **Date:** 2026-12-05

## Context

We need a container registry and a remote Terraform backend with locking.

## Decision

- Publish container images to GitHub Container Registry (GHCR).
- Store Terraform state in Azure Storage, one state file per environment.

## Consequences

- No Azure Container Registry to pay for or manage; images live next to the code.
- State storage is shared platform infrastructure, created outside this repository.
