terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  backend "azurerm" {
    resource_group_name  = "cityoftraitorscom"
    storage_account_name = "cityoftraitorsinfra"
    container_name       = "cityoftraitors-infra-container"
    key                  = "cityoftraitors-infra/cloudflare.tfstate"
  }

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.30"
    }
  }
}

provider "cloudflare" {
  # Requires CLOUDFLARE_API_TOKEN environment variable to be set
}
