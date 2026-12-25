resource "azurerm_resource_group" "cityoftraitors_rg" {
  name     = "cityoftraitorscom"
  location = "East US 2"

  tags = {
    project    = "cityoftraitors.com"
    managed_by = "terraform"
  }

  lifecycle {
    prevent_destroy = true
  }
}
