terraform {
  required_version = ">= 1.9"

  cloud {
    organization = "grabreu" # TODO(template): HCP Terraform organization
    workspaces {
      name = "monorepo-dev" # TODO(template): HCP Terraform workspace
    }
  }

  required_providers {
    azurerm    = { source = "hashicorp/azurerm", version = "~> 4.0" }
    cloudflare = { source = "cloudflare/cloudflare", version = "~> 5.0" }
  }
}

provider "azurerm" {
  features {}
  # subscription_id is read from the ARM_SUBSCRIPTION_ID environment variable
}

provider "cloudflare" {}
