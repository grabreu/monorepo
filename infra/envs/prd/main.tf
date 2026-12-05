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
    }
  }

  lifecycle {
    ignore_changes = [template[0].container[0].image]
  }
}
