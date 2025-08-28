resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

module "networking" {
  source              = "../../modules/networking"
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  vnet_cidr           = var.vnet_cidr
  subnet_appgw_cidr   = var.subnet_appgw_cidr
  subnet_vm_cidr      = var.subnet_vm_cidr
  subnet_db_cidr      = var.subnet_db_cidr
  tags                = var.tags

}


module "database" {
  source              = "../../modules/database"
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  nat_egress_ip       = module.networking.nat_public_ip
  db_admin_user       = var.db_admin_user
  db_admin_password   = var.db_admin_password
  db_name             = var.db_name
  
  tags                = var.tags
}

module "compute" {
  source              = "../../modules/compute"
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  subnet_appgw_id     = module.networking.subnet_appgw_id
  subnet_vm_id        = module.networking.subnet_vm_id

  app_name            = var.app_name
  vm_admin_username   = var.vm_admin_username
  ssh_public_key      = var.ssh_public_key

  db_host             = module.database.db_fqdn
  db_user             = var.db_admin_user
  db_password         = var.db_admin_password
  db_name             = var.db_name

  
  instance_size       = "Standard_B2ms"
  instance_count      = 2
  autoscale_min       = 2
  autoscale_max       = 6

  tags                = var.tags
}