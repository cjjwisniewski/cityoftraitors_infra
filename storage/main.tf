resource "azurerm_storage_account" "cityoftraitors" {
  name                            = "cityoftraitorscom"
  resource_group_name             = data.azurerm_resource_group.cityoftraitors_rg.name
  location                        = data.azurerm_resource_group.cityoftraitors_rg.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  allow_nested_items_to_be_public = false
  https_traffic_only_enabled      = true
  min_tls_version                 = "TLS1_2"

  custom_domain {
    name          = "cityoftraitors.com"
    use_subdomain = true
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_storage_account_static_website" "cityoftraitors" {
  storage_account_id = azurerm_storage_account.cityoftraitors.id
  index_document     = "index.html"
  error_404_document = "404.html"
}
