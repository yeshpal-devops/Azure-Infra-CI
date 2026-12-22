module "rg" {
  source   = "../../modules/rg"
  name     = "${var.name}-rg"
  location = var.location
  tags     = local.tags
}

module "vnet" {
  source              = "../../modules/vnet"
  name                = "${var.name}-vnet"
  resource_group_name = module.rg.name
  location            = module.rg.location
  address_space       = var.vnet_cidr
  tags                = local.tags
}

locals {
  tags = {
    environment = "dev"
    managed_by  = "terraform"
    purpose     = "portfolio-lab"
  }
}
