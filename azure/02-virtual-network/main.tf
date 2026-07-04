# A basic but complete network layout:
#
#   Resource Group
#     └── Virtual Network (10.10.0.0/16)
#           └── Subnet "web" (10.10.1.0/24)
#                 └── Network Security Group (allow SSH + HTTP)
#
# VNets, subnets and NSGs are FREE, so this is a safe example to leave running.

resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

# The Virtual Network — your private, isolated IP space in Azure.
resource "azurerm_virtual_network" "main" {
  name                = "vnet-demo"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  address_space       = [var.vnet_cidr]
  tags                = var.tags
}

# A subnet carves a slice of the VNet address space for a group of resources.
resource "azurerm_subnet" "web" {
  name                 = "snet-web"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = [var.subnet_cidr]
}

# A Network Security Group is a stateful firewall of allow/deny rules that you
# attach to a subnet (or a NIC). Here we allow inbound SSH and HTTP.
resource "azurerm_network_security_group" "web" {
  name                = "nsg-web"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  tags                = var.tags

  security_rule {
    name                       = "allow-ssh"
    priority                   = 100 # lower number = evaluated first
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = var.allowed_ssh_cidr
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "allow-http"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

# Bind the NSG to the subnet so its rules take effect for everything in it.
resource "azurerm_subnet_network_security_group_association" "web" {
  subnet_id                 = azurerm_subnet.web.id
  network_security_group_id = azurerm_network_security_group.web.id
}
