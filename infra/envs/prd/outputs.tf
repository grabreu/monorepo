output "resource_group" {
  value = azurerm_resource_group.app.name
}

output "api_name" {
  value = azurerm_container_app.api.name
}

output "api_url" {
  value = "https://${var.api_domain}"
}

output "web_project_name" {
  value = cloudflare_pages_project.web.name
}

output "web_url" {
  value = "https://${var.web_domain}"
}
