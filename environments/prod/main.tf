variable "environment" {
  type    = string
  default = "prod"
}

variable "regions" {
  type    = list(string)
  default = ["centralindia", "eastus"]
}

module "network_india" {
  source               = "../../modules/network"
  resource_group_name  = "rg-3tier-india-${var.environment}"
  location             = "centralindia"
  vnet_cidr            = "10.10.0.0/16"
  frontend_subnet_cidr = "10.10.1.0/24"
  backend_subnet_cidr  = "10.10.2.0/24"
  database_subnet_cidr = "10.10.3.0/24"
  bastion_subnet_cidr  = "10.10.4.0/26"
}

module "network_usa" {
  source               = "../../modules/network"
  resource_group_name  = "rg-3tier-usa-${var.environment}"
  location             = "eastus"
  vnet_cidr            = "10.20.0.0/16"
  frontend_subnet_cidr = "10.20.1.0/24"
  backend_subnet_cidr  = "10.20.2.0/24"
  database_subnet_cidr = "10.20.3.0/24"
  bastion_subnet_cidr  = "10.20.4.0/26"
}
