#data "azurerm_client_config" "current" {}

#import {
  #to = azurerm_resource_group.temp_resource_group_1
  #id = "/subscriptions/${data.azurerm_client_config.current.subscription_id}/resourceGroups/temp_rg1"
#}

terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
  resource_provider_registrations = "core"
}

module "demo" {
  source = "./modules/demo"

  prefix = var.prefix
  region = var.region
  resource_groups = var.resource_groups
  virtual_networks = var.virtual_networks
  tags = var.tags
}
/*
moved {
  from = azurerm_resource_group.demo
  to   = module.demo.azurerm_resource_group.demo
}

moved {
  from = azurerm_virtual_network.demo
  to   = module.demo.azurerm_virtual_network.demo
}

moved {
  from = azurerm_subnet.demo
  to   = module.demo.azurerm_subnet.demo
}
*/