output "db_fqdn" {
  value       = azurerm_mysql_flexible_server.db.fqdn
  description = "The fully qualified domain name (FQDN) of the MySQL Flexible Server."
}
