# 0001. Monorepo per product

- **Status:** accepted
- **Date:** 2026-12-05

## Context

The product has an API, a web app and its own infrastructure, which change together often.

## Decision

Keep all of them in a single repository, one folder per app under `apps/`, with a language-neutral root.

## Consequences

- Cross-app changes land in one pull request.
- Each app keeps its own tooling and workflow, triggered only by its own paths.
- Shared platform infrastructure stays in a separate repository.
