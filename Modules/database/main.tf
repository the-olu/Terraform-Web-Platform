resource "azurerm_mysql_flexible_server" "db" {
  name                   = "mysql-${var.db_name}"
  resource_group_name    = var.resource_group_name
  location               = var.location
  administrator_login    = var.db_admin_user
  administrator_password = var.db_admin_password
  sku_name               = var.sku_name
  version                = var.mysql_version

  storage {
    auto_grow_enabled = true
    iops              = 600
    size_gb           = 20
  }

   #backup 
  backup_retention_days        = 7
  geo_redundant_backup_enabled = false
  

  tags = var.tags
}

resource "azurerm_mysql_flexible_database" "appdb" {
  name                = var.db_name
  resource_group_name = var.resource_group_name
  server_name         = azurerm_mysql_flexible_server.db.name
  charset             = "utf8"
  collation           = "utf8_general_ci"
}

resource "azurerm_mysql_flexible_server_firewall_rule" "nat_only" {
  name                = "allow-nat-egress"
  resource_group_name = var.resource_group_name
  server_name         = azurerm_mysql_flexible_server.db.name
  start_ip_address    = var.nat_egress_ip
  end_ip_address      = var.nat_egress_ip
}