terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "3.4.0"
    }
  }
  
}
provider "azurerm" {
  # Configuration options
  features {}
subscription_id = "9eefab80-8fba-42c2-933a-cad2565045dd"
}

resource "azurerm_resource_group" "Demo_Cloud_ResourceGroup" {
  name  = "DC_Resource_Group"
  location = "West Europe"
}
##### Creation of VNET and Subnets ###############

resource "azurerm_virtual_network" "DC_VNET" {
  name = "DC_VNET"
  location = "Central India"
  resource_group_name = "DC_Resource_Group"
  address_space = ["10.7.0.0/16"]
}
resource "azurerm_subnet" "DC_VM_Subnet" {
  name = "DC_VM_Subnet"
  address_prefixes = ["10.7.0.0/24"]
  resource_group_name = "DC_Resource_Group"
  virtual_network_name = azurerm_virtual_network.DC_VNET.name
}
resource "azurerm_subnet" "GatewaySubnet" {
  name = "GatewaySubnet"
  address_prefixes = ["10.7.1.0/24"]
  resource_group_name = "DC_Resource_Group"
  virtual_network_name = azurerm_virtual_network.DC_VNET.name
}

