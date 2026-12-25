terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  backend "azurerm" {
    resource_group_name  = "cityoftraitorscom"
    storage_account_name = "cityoftraitorsinfra"
    container_name       = "cityoftraitors-infra-container"
    key                  = "cityoftraitors-infra/app_registrations.tfstate"
  }
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}