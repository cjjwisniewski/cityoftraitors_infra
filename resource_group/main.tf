resource "azurerm_resource_group" "cityoftraitors_rg" {
  name     = "cityoftraitorscom"
  location = "East US 2"

  lifecycle {
    prevent_destroy = true
  }
}
