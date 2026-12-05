# TODO(template): shared platform names (RG and Container Apps Environment)
data "azurerm_container_app_environment" "shared" {
  name                = "cae-grabreu-${local.suffix}"
  resource_group_name = "rg-grabreu-${local.suffix}"
}
