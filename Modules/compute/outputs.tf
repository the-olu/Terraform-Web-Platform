output "appgw_public_ip" {
  value       = azurerm_public_ip.appgw_pip.ip_address
  description = "The public IP address of the Application Gateway."
}

output "appgw_frontend_fqdn" {
  value       = azurerm_public_ip.appgw_pip.fqdn
  description = "The fully qualified domain name (FQDN) of the Application Gateway frontend."
}

output "vmss_id" {
  value       = azurerm_linux_virtual_machine_scale_set.vmss.id
  description = "The ID of the Virtual Machine Scale Set (VMSS)."
}
