//Documentação Azure backend: https://developer.hashicorp.com/terraform/language/backend/azurerm
//Documentação File: https://developer.hashicorp.com/terraform/language/functions/file

terraform {
  required_version = ">= 1.3.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "3.49.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "cmoreiraremotestate"
    container_name       = "vhds"
    key                  = "azure-vm/terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}

data "terraform_remote_state" "vnet" {
  backend = "azurerm"
  config = {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "cmoreiraremotestate"
    container_name       = "vhds"
    key                  = "azure-vpc/terraform.tfstate"
  }
}