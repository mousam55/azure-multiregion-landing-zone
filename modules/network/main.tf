variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "vnet_cidr" { type = string }
variable "frontend_subnet_cidr" { type = string }
variable "backend_subnet_cidr" { type = string }
variable "database_subnet_cidr" { type = string }
variable "bastion_subnet_cidr" { type = string }

resource "azurerm_virtual_network" "this" {
  name                = "vnet-${var.location}-3tier"
  address_space       = [var.vnet_cidr]
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_subnet" "frontend" {
  name                 = "FrontendSubnet"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [var.frontend_subnet_cidr]
}

resource "azurerm_subnet" "backend" {
  name                 = "BackendSubnet"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [var.backend_subnet_cidr]
}

resource "azurerm_subnet" "database" {
  name                 = "DatabaseSubnet"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [var.database_subnet_cidr]
}

resource "azurerm_subnet" "bastion" {
  name                 = "AzureBastionSubnet"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [var.bastion_subnet_cidr]
}

resource "azurerm_network_security_group" "tier_nsg" {
  for_each            = toset(["frontend", "backend", "database"])
  name                = "nsg-${each.key}-${var.location}"
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_lb" "internal" {
  name                = "ilb-backend-${var.location}"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Standard"

  frontend_ip_configuration {
    name      = "ilb-frontend"
    subnet_id = azurerm_subnet.backend.id
  }
}
