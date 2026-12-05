# 0002. .NET API on Azure Container Apps

- **Status:** proposed
- **Date:** 2026-12-05

## Context

The API needs a managed, container-based host with scale to zero and no cluster to operate.

## Decision

Build the API in .NET, ship it as a container image and run it on Azure Container Apps.

## Consequences

- No Kubernetes to manage; scaling and revisions are handled by ACA.
- The Container Apps Environment is shared and owned by the platform repository.
