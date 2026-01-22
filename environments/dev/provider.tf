terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rgworkload"
    storage_account_name = "storageworkload"
    container_name       = "containerworkload"
    key                  = "terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = "c2ff8f87-8df5-4110-b5da-f0db4e0f3a27"
}
