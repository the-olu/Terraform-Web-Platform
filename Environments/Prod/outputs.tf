output "app_gateway_public_ip" {
  value       = module.compute.appgw_public_ip
  description = "The public IP address of the Application Gateway."
}

output "app_url" {
  value       = "http://${module.compute.appgw_public_ip}"
  description = "The application URL accessible via the Application Gateway."
}

output "db_fqdn" {
  value       = module.database.db_fqdn
  description = "The fully qualified domain name (FQDN) of the database server."
}
