resource "azurerm_storage_account" "cityoftraitors" {
  name                            = "cityoftraitorscom"
  resource_group_name             = data.azurerm_resource_group.cityoftraitors_rg.name
  location                        = data.azurerm_resource_group.cityoftraitors_rg.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  allow_nested_items_to_be_public = false
  https_traffic_only_enabled      = true
  min_tls_version                 = "TLS1_2"

  blob_properties {
    versioning_enabled = true

    delete_retention_policy {
      days = 30
    }

    container_delete_retention_policy {
      days = 30
    }
  }

  custom_domain {
    name          = "cityoftraitors.com"
    use_subdomain = true
  }

  tags = {
    project    = "cityoftraitors.com"
    purpose    = "static-site"
    managed_by = "terraform"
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

resource "azurerm_storage_management_policy" "cityoftraitors_lifecycle" {
  storage_account_id = azurerm_storage_account.cityoftraitors.id

  rule {
    name    = "expire-old-blob-versions"
    enabled = true

    filters {
      blob_types = ["blockBlob"]
    }

    actions {
      version {
        delete_after_days_since_creation = 30
      }
    }
  }
}
