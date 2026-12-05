# infra

Product infrastructure as code with Terraform (Azure + Cloudflare).

## Layout

```text
infra/envs/
├── dev/    # dev environment root module
└── prd/    # prd environment root module
```

Each environment is an independent root module with its own HCP Terraform workspace and the same files:
`backend.tf`, `variables.tf`, `<env>.tfvars`, `locals.tf`, `data.tf`, `main.tf` and `outputs.tf`.

## Naming

`<type>-<name>-<env>-<region>`, e.g. in Brazil South (`brs`), with `<env>` = `dev` or `prd`:

| Resource | Name | Owner |
| --- | --- | --- |
| Shared resource group | `rg-grabreu-<env>-brs` | platform |
| Container Apps Environment | `cae-grabreu-<env>-brs` | platform |
| Product resource group | `rg-monorepo-<env>-brs` | this repo |
| API Container App | `ca-monorepo-api-<env>-brs` | this repo |

## Prerequisites

1. Azure CLI logged in, with the subscription exported (never committed):

   ```powershell
   az login
   $env:ARM_SUBSCRIPTION_ID = "<subscription-id>"
   ```

2. HCP Terraform: organization `grabreu`, run `terraform login`. After the first `terraform init`, set each workspace (`monorepo-dev`, `monorepo-prd`) **Execution Mode** to **Local** in Settings → General, so plans use your Azure credentials.

3. Shared platform resources (normally owned by the platform repo; for a quick test, create them by hand, replacing `dev` with `prd` for production):

   ```powershell
   az group create --name rg-grabreu-dev-brs --location brazilsouth

   az containerapp env create `
     --name cae-grabreu-dev-brs `
     --resource-group rg-grabreu-dev-brs `
     --location brazilsouth
   ```

## Usage

```powershell
cd infra/envs/dev   # or infra/envs/prd
terraform init
terraform plan  -var-file="dev.tfvars"   # prd.tfvars in prd
terraform apply -var-file="dev.tfvars"
```

prd differs from dev only in `prd.tfvars` (`api_min_replicas = 1`, no cold start).

Check only (no backend):

```bash
terraform fmt -check
terraform init -backend=false
terraform validate
```

Lint with [TFLint](https://github.com/terraform-linters/tflint) (config in [`.tflint.hcl`](.tflint.hcl), Terraform recommended preset + `azurerm` ruleset), from `infra/`:

```bash
tflint --init
tflint --recursive --config "$(pwd)/.tflint.hcl"
```

## Principles

- Only resources owned by this product live here.
- Shared platform resources are read via `data` sources, never created here.
- State lives in HCP Terraform. See [ADR 0004](../docs/adr/0004-ghcr-and-hcp-terraform-state.md).
