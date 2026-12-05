output "resource_group" {
  value = azurerm_resource_group.app.name
}

output "api_name" {
  value = azurerm_container_app.api.name
}

output "api_url" {
  value = "https://${azurerm_container_app.api.ingress[0].fqdn}"
}
