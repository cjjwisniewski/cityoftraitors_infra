resource "azurerm_storage_account" "cityoftraitors_infra_storage" {
  name                            = "cityoftraitorsinfra"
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

  tags = {
    project    = "cityoftraitors.com"
    purpose    = "terraform-state"
    managed_by = "terraform"
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_storage_container" "cityoftraitors_infra_container" {
  name                  = "cityoftraitors-infra-container"
  storage_account_id    = azurerm_storage_account.cityoftraitors_infra_storage.id
  container_access_type = "private"

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_storage_management_policy" "cityoftraitors_infra_lifecycle" {
  storage_account_id = azurerm_storage_account.cityoftraitors_infra_storage.id

  rule {
    name    = "expire-old-state-versions"
    enabled = true

    filters {
      blob_types = ["blockBlob"]
    }

    actions {
      version {
        delete_after_days_since_creation = 90
      }
    }
  }
}
