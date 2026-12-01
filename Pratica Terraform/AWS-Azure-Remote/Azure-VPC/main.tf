// Documentação https://developer.hashicorp.com/terraform/language/backend/azurerm

terraform {

  required_version = ">= 1.3.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.0.0"
    }
  }


  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "cmoreiraremotestate"
    key                  = "azure-vpc/terraform.tfstate"
    container_name       = "vhds"

  }
}

provider "azurerm" {
  features {}
}


