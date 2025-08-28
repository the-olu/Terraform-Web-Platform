output "vnet_id" {
  value       = azurerm_virtual_network.vnet.id
  description = "The ID of the Virtual Network."
}

output "vnet_cidr" {
  value       = var.vnet_cidr
  description = "The CIDR of the Virtual Network."
}

output "subnet_appgw_id" {
  value       = azurerm_subnet.appgw.id
  description = "The ID of the Application Gateway subnet."
}

output "subnet_vm_id" {
  value       = azurerm_subnet.vm.id
  description = "The ID of the Virtual Machine subnet."
}

output "subnet_vm_cidr" {
  value       = var.subnet_vm_cidr
  description = "The CIDR of the VM subnet (needed for NSG rules)."
}

output "subnet_db_id" {
  value       = azurerm_subnet.db.id
  description = "The ID of the Database subnet."
}

output "nat_public_ip" {
  value       = azurerm_public_ip.nat_eip.ip_address
  description = "The public IP address associated with the NAT gateway."
}
