# infra

Product infrastructure as code with Terraform (Azure + Cloudflare).

**Status:** planned. No `.tf` files yet.

## Layout

```text
infra/envs/
├── dev/    # dev environment root module
└── prd/    # prd environment root module
```

Each environment is an independent root module with its own state and the same files:
`main.tf`, `variables.tf`, `versions.tf` and `backend.tf`.

## Usage

Run from the environment folder (`infra/envs/dev` or `infra/envs/prd`):

```bash
terraform fmt -check
terraform init -backend=false
terraform validate
```

`terraform apply` only runs from CI, never from a laptop.

## Principles

- Only resources owned by this product live here.
- Shared platform resources (Container Apps Environment, Log Analytics, state storage) are read via `data` sources, never created here.
- State is stored in Azure Storage, one state file per environment. See [ADR 0004](../docs/adr/0004-ghcr-and-azure-storage-state.md).
