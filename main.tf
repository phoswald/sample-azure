
# Configure the Azure provider
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  required_version = ">= 1.1.0"

  backend "azurerm" {}
}

# azurerm 4.x requires a subscription ID; supply it via the environment:
#   export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)
provider "azurerm" {
  features {}
}

variable "resource_group_name" {
  default = "my-rg-1"
}

variable "region" {
  default = "switzerlandnorth"
}

resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.region

  tags = {
    Environment = "Terraform Playground"
  }
}

resource "azurerm_virtual_network" "vnet" {
  name                = "my-vnet-1"
  address_space       = ["10.0.0.0/16"]
  location            = var.region
  resource_group_name = azurerm_resource_group.rg.name

  tags = {
    Environment = "Terraform Playground"
  }
}

output "resource_group_id" {
  value = azurerm_resource_group.rg.id
}
