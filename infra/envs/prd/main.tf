resource "azurerm_resource_group" "app" {
  name     = "rg-${var.app_name}-${local.suffix}"
  location = var.location
  tags     = local.tags
}

resource "azurerm_container_app" "api" {
  name                         = "ca-${var.app_name}-api-${local.suffix}"
  resource_group_name          = azurerm_resource_group.app.name
  container_app_environment_id = data.azurerm_container_app_environment.shared.id
  revision_mode                = "Single"
  tags                         = local.tags

  ingress {
    external_enabled = true
    target_port      = var.api_port
    traffic_weight {
      latest_revision = true
      percentage      = 100
    }
  }

  template {
    min_replicas = var.api_min_replicas
    max_replicas = 1

    container {
      name   = "api"
      image  = var.api_image
      cpu    = 0.25
      memory = "0.5Gi"

      env {
        name  = "Cors__AllowedOrigins"
        value = "https://${var.web_domain}"
      }
    }
  }

  lifecycle {
    ignore_changes = [template[0].container[0].image]
  }
}

resource "cloudflare_dns_record" "api" {
  zone_id = var.cf_zone_id
  name    = var.api_domain
  type    = "CNAME"
  content = azurerm_container_app.api.ingress[0].fqdn
  proxied = false
  ttl     = 1
}

resource "cloudflare_dns_record" "api_verification" {
  zone_id = var.cf_zone_id
  name    = "asuid.${var.api_domain}"
  type    = "TXT"
  content = azurerm_container_app.api.custom_domain_verification_id
  ttl     = 1
}

resource "azurerm_container_app_custom_domain" "api" {
  name             = var.api_domain
  container_app_id = azurerm_container_app.api.id

  depends_on = [
    cloudflare_dns_record.api,
    cloudflare_dns_record.api_verification,
  ]

  lifecycle {
    ignore_changes = [certificate_binding_type, container_app_environment_certificate_id]
  }
}

resource "cloudflare_pages_project" "web" {
  account_id        = var.cf_account_id
  name              = "${var.app_name}-web-${var.env}"
  production_branch = "main"
}

resource "cloudflare_pages_domain" "web" {
  account_id   = var.cf_account_id
  project_name = cloudflare_pages_project.web.name
  name         = var.web_domain
}

resource "cloudflare_dns_record" "web" {
  zone_id = var.cf_zone_id
  name    = var.web_domain
  type    = "CNAME"
  content = cloudflare_pages_project.web.subdomain
  proxied = true
  ttl     = 1
}
