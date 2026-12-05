# Architecture overview

```mermaid
flowchart LR
  user((User)) --> dns[Cloudflare DNS]
  mobile[mobile<br/>Flutter<br/>Play Store / App Store] --> api
  dns --> web[web<br/>React SPA<br/>Cloudflare Workers]
  dns --> api[api<br/>.NET<br/>Azure Container Apps]
  web --> api
  ci[GitHub Actions] -->|image| ghcr[(GHCR)]
  ghcr --> api
```

- **web**: static SPA served by a Cloudflare Worker (static assets) on `<env>.monorepo.grabreu.com`; calls the API over HTTPS.
- **api**: stateless .NET container on Azure Container Apps, on `api.<env>.monorepo.grabreu.com` (prd without `<env>.`).
- **mobile**: Flutter app for Android and iOS, distributed through the stores; calls the same API.
- **DNS**: Cloudflare zone, API records managed by Terraform in `infra/`; the web record is created by `wrangler`.
- **CI/CD**: GitHub Actions, one workflow per app. API and web deploy dev then prd from `main` (prd approval optional); mobile uploads to the stores' test channels. Infra CI only checks (fmt, validate, tflint); Terraform is applied locally.
- **Shared platform**: Container Apps Environment and Log Analytics live in a separate repository.
