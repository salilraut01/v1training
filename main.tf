terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "3.4.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "9eefab80-8fba-42c2-933a-cad2565045dd"
}

resource "azurerm_resource_group" "Demo_Cloud_ResourceGroup" {
  name     = "DC_Resource_Group"
  location = "West Europe"
}

##### Creation of VNET and Subnets ###############

resource "azurerm_virtual_network" "DC_VNET" {
  name                = "DC_VNET"
  location            = "Central India"
  resource_group_name = "DC_Resource_Group"
  address_space       = ["10.7.0.0/16"]
}

resource "azurerm_subnet" "DC_VM_Subnet" {
  name                 = "DC_VM_Subnet"
  address_prefixes     = ["10.7.0.0/24"]
  resource_group_name  = "DC_Resource_Group"
  virtual_network_name = azurerm_virtual_network.DC_VNET.name
}

resource "azurerm_subnet" "GatewaySubnet" {
  name                 = "GatewaySubnet"
  address_prefixes     = ["10.7.1.0/24"]
  resource_group_name  = "DC_Resource_Group"
  virtual_network_name = azurerm_virtual_network.DC_VNET.name
}

##### Network Security Groups and Rules ###############

resource "azurerm_network_security_group" "DC_VM_NSG" {
  name                = "DC_VM_NSG"
  location            = "Central India"
  resource_group_name = "DC_Resource_Group"
}

# Allow SSH
resource "azurerm_network_security_rule" "allow_ssh" {
  name                        = "Allow-SSH"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = "DC_Resource_Group"
  network_security_group_name = azurerm_network_security_group.DC_VM_NSG.name
}

# Allow RDP
resource "azurerm_network_security_rule" "allow_rdp" {
  name                        = "Allow-RDP"
  priority                    = 110
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = "DC_Resource_Group"
  network_security_group_name = azurerm_network_security_group.DC_VM_NSG.name
}

# Allow HTTP
resource "azurerm_network_security_rule" "allow_http" {
  name                        = "Allow-HTTP"
  priority                    = 120
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "80"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = "DC_Resource_Group"
  network_security_group_name = azurerm_network_security_group.DC_VM_NSG.name
}

# Allow HTTPS
resource "azurerm_network_security_rule" "allow_https" {
  name                        = "Allow-HTTPS"
  priority                    = 130
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = "DC_Resource_Group"
  network_security_group_name = azurerm_network_security_group.DC_VM_NSG.name
}

# Associate NSG with VM Subnet
resource "azurerm_subnet_network_security_group_association" "DC_VM_Subnet_NSG" {
  subnet_id                 = azurerm_subnet.DC_VM_Subnet.id
  network_security_group_id = azurerm_network_security_group.DC_VM_NSG.id
}