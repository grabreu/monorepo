# Architecture overview

```mermaid
flowchart LR
  user((User)) --> web[web<br/>React SPA<br/>Cloudflare Pages]
  web --> api[api<br/>.NET<br/>Azure Container Apps]
  ci[GitHub Actions] -->|image| ghcr[(GHCR)]
  ghcr --> api
```

- **web**: static SPA served by Cloudflare Pages; calls the API over HTTPS.
- **api**: stateless .NET container on Azure Container Apps.
- **CI/CD**: GitHub Actions, one workflow per app, deploying dev then prd (manual approval).
- **Shared platform**: Container Apps Environment, Log Analytics and Terraform state storage live in a separate repository.
